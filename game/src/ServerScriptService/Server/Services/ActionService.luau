--[[
	ActionService — única puerta de entrada de las acciones del cliente.

	El cliente llama Remotes.Action:InvokeServer(acción, id, cantidad) y recibe
	{ ok = boolean, message = string, extra = datos opcionales }. El servidor nunca confía en el cliente:
	valida tipos, límite de solicitudes, distancia a la estación y reglas del
	juego (PlayerLogic) antes de cambiar datos.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local Config = require(Shared.Config)
local GameData = require(Shared.GameData)
local PlayerLogic = require(Shared.PlayerLogic)
local DataService = require(script.Parent.DataService)
local Net = require(script.Parent.Net)
local WorldService = require(script.Parent.WorldService)
local CharacterService = require(script.Parent.CharacterService)
local BossService = require(script.Parent.BossService)
local PetService = require(script.Parent.PetService)
local MonetizationService = require(script.Parent.MonetizationService)
local PlotService = require(script.Parent.PlotService)
local TrainingService = require(script.Parent.TrainingService)

local random = Random.new()

local ActionService = {}

-- Efecto de sonido de cada acción cuando sale bien (DEV-014)
local ACTION_SOUNDS = {
	sell = "comprar",
	sellPart = "comprar",
	buyUpgrade = "comprar",
	buyPlotUpgrade = "comprar",
	buyCarryUpgrade = "comprar",
	hatchEgg = "abrir_capsula",
	openCapsule = "abrir_capsula",
	claimDaily = "guardar_botin",
	claimPlaytime = "guardar_botin",
	claimLegacy = "abrir_capsula",
	craft = "comprar",
}

-- acción → estación requerida y función que la ejecuta
local ACTIONS = {
	stopTraining = {
		run = function(_, _, _, player)
			if not TrainingService.stop(player) then return false, "No estás entrenando." end
			return true, "Dejaste de entrenar."
		end,
	},
	-- station: estación compartida · plotPart: parte del plot PROPIO (DEV-008)
	craft = {
		plotPart = "workshop",
		run = function(data, id)
			local ok, message, _, key, xp = PlayerLogic.craft(data, id)
			if not ok then return false, message end
			return true, message, {watchKey = key, xp = xp}
		end,
	},
	sell = {
		station = "shop",
		run = function(data, id, amount)
			return PlayerLogic.sell(data, id, amount)
		end,
	},
	-- DEC-028: vender piezas de reloj sueltas
	sellPiece = {
		station = "shop",
		run = function(data, id, amount)
			return PlayerLogic.sellPiece(data, id, amount)
		end,
	},
	sellPart = {
		station = "shop",
		run = function(data, id, amount)
			return PlayerLogic.sellPart(data, id, amount)
		end,
	},
	discardPart = {
		station = nil, -- se puede tirar en cualquier lugar (BUG-001)
		run = function(data, id, amount)
			return PlayerLogic.discardPart(data, id, amount)
		end,
	},
	buyUpgrade = {
		station = "shop",
		run = function(data, id)
			if not table.find(GameData.UpgradeOrder, id) then
				return false, "Esa mejora se compra en tu plot."
			end
			return PlayerLogic.buyUpgrade(data, id)
		end,
	},
	hatchEgg = {
		station = "pets",
		affectsCharacter = true,
		run = function(data, id)
			local ok, message, petId = PlayerLogic.hatchEgg(data, id, random:NextNumber())
			return ok, message, ok and {petId = petId, eggId = id} or nil
		end,
	},
	-- Manejo de mascotas: desde la Mochila, en cualquier lugar.
	equipPet = {
		affectsCharacter = true,
		run = function(data, id)
			return PlayerLogic.equipPet(data, id)
		end,
	},
	unequipPet = {
		affectsCharacter = true,
		run = function(data, id)
			return PlayerLogic.unequipPet(data, id)
		end,
	},
	equipBest = {
		affectsCharacter = true,
		run = function(data)
			return PlayerLogic.equipBest(data)
		end,
	},
	releasePet = {
		run = function(data, id)
			return PlayerLogic.releasePet(data, id)
		end,
	},
	-- Mejoras del plot (vitrinas y caminadora), solo en el plot propio (DEV-008)
	buyPlotUpgrade = {
		plotPart = "plot",
		refreshPlot = true,
		run = function(data, id)
			if not table.find(GameData.PlotUpgradeOrder, id) then
				return false, "Esa mejora no es del plot."
			end
			return PlayerLogic.buyUpgrade(data, id)
		end,
	},
	-- Cápsulas y recompensas (DEV-009): en cualquier lugar
	openCapsule = {
		affectsCharacter = true,
		run = function(data, id)
			local ok, message, petId = PlayerLogic.openCapsule(data, id, random:NextNumber())
			return ok, message, ok and {petId = petId, eggId = id} or nil
		end,
	},
	-- Capacidad de carga (DEV-013): solo en el Puesto de Carga
	buyCarryUpgrade = {
		station = "carry",
		run = function(data, id)
			if not table.find(GameData.CarryUpgradeOrder, id) then
				return false, "Esa mejora no se vende aquí."
			end
			return PlayerLogic.buyUpgrade(data, id)
		end,
	},
	-- Ruleta diaria y ajustes (DEV-013): en cualquier lugar
	spinWheel = {
		run = function(data)
			return PlayerLogic.spinWheel(data, os.time(), random:NextNumber())
		end,
	},
	dismantle = {
		run = function(data,id) return PlayerLogic.dismantle(data,id) end,
	},
	setSetting = {
		run = function(data, id, value)
			if id=="runSpeed" then
				if type(value)~="number" or value~=value or math.abs(value)==math.huge then return false,"Velocidad inválida." end
				value=math.clamp(math.round(value),Config.BASE_WALKSPEED,PlayerLogic.speedLimit(data))
			end
			return PlayerLogic.setSetting(data, id, value)
		end,
	},
	-- Pieza del legado de la introducción (DEV-011): una vez, cerca de la plaza
	claimLegacy = {
		affectsCharacter = true,
		run = function(data, _, _, player)
			local character = player.Character
			local root = character and character:FindFirstChild("HumanoidRootPart")
			local spawnPosition = WorldService.SpawnPosition
			if not root or not spawnPosition or (root.Position - spawnPosition).Magnitude > Config.LEGACY_CLAIM_DISTANCE then
				return false, "La pieza está en la plaza donde apareciste."
			end
			return PlayerLogic.claimLegacy(data, random:NextNumber())
		end,
	},
	claimDaily = {
		run = function(data)
			return PlayerLogic.claimDaily(data, os.time())
		end,
	},
	claimPlaytime = {
		run = function(data, id)
			return PlayerLogic.claimPlaytime(data, os.time(), id)
		end,
	},
	-- Robux (DEV-006)
	buyPass = {
		run = function(data, id, _, player)
			return MonetizationService.promptPass(player, data, id)
		end,
	},
	buyProduct = {
		run = function(_, id, _, player)
			return MonetizationService.promptProduct(player, id)
		end,
	},
	contribute = {
		station = "boss",
		run = function(data, id, amount, player)
			return BossService.contribute(player, data, id, amount)
		end,
	},
	display = {
		plotPart = "plot",
		refreshPlot = true,
		run = function(data, id)
			return PlayerLogic.display(data, id)
		end,
	},
	swapDisplay = {
		plotPart = "plot",
		refreshPlot = true,
		run = function(data, pair)
			return PlayerLogic.swapDisplay(data, pair)
		end,
	},
	withdraw = {
		plotPart = "plot",
		refreshPlot = true,
		run = function(data, id)
			return PlayerLogic.withdraw(data, id)
		end,
	},
}

-- Límite de solicitudes por jugador (ventana de 1 segundo)
local lastHatch = {}
local requestLog = {} -- [Player] = { windowStart, count }

local function allowRequest(player)
	local now = os.clock()
	local entry = requestLog[player]
	if not entry or now - entry.windowStart >= 1 then
		requestLog[player] = { windowStart = now, count = 1 }
		return true
	end
	entry.count += 1
	return entry.count <= Config.REQUESTS_PER_SECOND
end

local function reply(ok, message, extra)
	return { ok = ok, message = message, extra = extra }
end

local function handle(player, actionName, id, amount)
	if not allowRequest(player) then
		return reply(false, "Vas demasiado rápido. Espera un momento.")
	end
	-- DEC-028: armar un reloj manda «reloj:4 claves» (hasta 40 caracteres)
	if type(actionName) ~= "string" or type(id) ~= "string" or #id > 40 then
		return reply(false, "Solicitud no válida.")
	end
	local action = ACTIONS[actionName]
	if not action then
		return reply(false, "Acción desconocida.")
	end
	if amount ~= nil and type(amount) ~= "number" then
		return reply(false, "Cantidad no válida.")
	end
	local data = DataService.get(player)
	if not data then
		return reply(false, "Tus datos aún se están cargando…")
	end
	if action.station and not WorldService.isNearStation(player, action.station, Config.STATION_DISTANCE) then
		return reply(false, "Acércate a la estación para hacer eso.")
	end
	if action.plotPart and not PlotService.isNear(player, action.plotPart, Config.STATION_DISTANCE) then
		return reply(false, "Acércate a tu plot para hacer eso.")
	end

	if player:GetAttribute("PaidRandomAllowed") ~= true then
		if actionName == "hatchEgg" then
			local egg = GameData.Eggs[id]
			if egg and egg.cost and data.coins - data.paidCoins < egg.cost then
				return reply(false, "Solo puedes abrir cápsulas con monedas ganadas jugando.")
			end
		elseif actionName == "openCapsule" and (data.capsules[id] or 0) <= (data.paidCapsules[id] or 0) then
			return reply(false, "No hay cápsulas gratuitas de ese tipo.")
		elseif actionName == "spinWheel" and not PlayerLogic.spinStatus(data, os.time()) then
			return reply(false, "Tu próximo giro gratuito estará disponible mañana.")
		end
	end
	local levelBefore = PlayerLogic.level(data)
	local ok, message, extra = action.run(data, id, amount or 1, player)
	if ok then
		if PlayerLogic.level(data) > levelBefore then
			Net.sound(player, "subir_nivel")
		elseif ACTION_SOUNDS[actionName] then
			Net.sound(player, ACTION_SOUNDS[actionName])
		end
		DataService.replicate(player)
		if actionName == "buyUpgrade" or action.affectsCharacter then
			CharacterService.apply(player)
		end
		if action.affectsCharacter then
			PetService.refresh(player,actionName=="equipPet" and id or nil)
		end
		if action.refreshPlot then
			PlotService.refresh(player)
		end
	end
	return reply(ok, message, extra)
end

function ActionService.init()
	Net.Action.OnServerInvoke = function(player, actionName, id, amount)
		if actionName=="hatchEgg" or actionName=="openCapsule" then
			local now=os.clock()
			if now-(lastHatch[player] or -1)<.33 then return reply(false,"Espera un momento.") end
			lastHatch[player]=now
		end
		local success, result = pcall(handle, player, actionName, id, amount)
		if success then
			return result
		end
		warn("[ActionService] Error procesando", actionName, "de", player.Name, ":", result)
		return reply(false, "Ocurrió un error. Inténtalo de nuevo.")
	end
	Players.PlayerRemoving:Connect(function(player)
		lastHatch[player] = nil
		requestLog[player] = nil
	end)
end

return ActionService

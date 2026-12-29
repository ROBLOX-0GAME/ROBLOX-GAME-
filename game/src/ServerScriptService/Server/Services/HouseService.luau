--[[
	HouseService — casas, robo de piezas y persecución (DEV-003).

	Flujo (DEC-024):
	  1. El dueño DUERME. Entras a su casa y mantienes el botón sobre una pieza
	     → va a tu botín (lo llevas encima, todavía no es tuyo) junto con las
	     monedas que trae en esa zona.
	  2. Si pasas más de Config.OWNER_WAKE_SECONDS dentro, el dueño despierta y
	     te persigue: dentro de su casa es lento; fuera corre casi como la
	     velocidad que exige su zona.
	  3. Si llegas a la base segura, el botín se guarda en tu mochila y cobras
	     sus monedas. Si el dueño te atrapa (o caes), pierdes el botín y te echa.
	  4. El dueño se rinde si llegas a la base, si te alejas demasiado o tras
	     Config.CHASE_MAX_SECONDS, y vuelve a dormir.

	Cada zona tiene 4 casas con 5 piezas. Cada pieza es única en el servidor
	(quien la roba primero se la lleva) y no reaparece sola: todas se renuevan
	cuando se reinicia la zona de carreras cada 5 min (RaceService, DEC-029).
	Cada dueño persigue a un ladrón a la vez; los demás esperan en cola.
]]

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local Config = require(Shared.Config)
local GameData = require(Shared.GameData)
local PlayerLogic = require(Shared.PlayerLogic)
local AssetLibrary = require(Shared.AssetLibrary)
local DataService = require(script.Parent.DataService)
local Net = require(script.Parent.Net)
local OwnerNpc = require(script.Parent.OwnerNpc)
local Pursuit = require(script.Parent.Pursuit)
local WorldService = require(script.Parent.WorldService)

local Metrics = require(script.Parent.Metrics)
local HouseService = {}

local random = Random.new()
local houses = {}
local npcFolder = nil

-- Medidas de una casa
local RoutePlan = require(Shared.RoutePlan)
local HOUSE_WIDTH = RoutePlan.width -- eje X
local HOUSE_DEPTH = RoutePlan.depth -- eje Z
local HOUSE_HEIGHT = 12
local DOOR_WIDTH = 8
local DOOR_HEIGHT = 9
local HOUSE_OFFSET_X = RoutePlan.offset -- distancia del camino al centro de la casa
-- DEC-033. Dos muebles por pared, dejando libre la entrada y el centro.
local FURNITURE = {
	{8,-6,"Armario"}, {8,6,"Relojera"}, {3,-9,"Comoda"}, {3,9,"Estufa"},
	{-3,9,"Armario"}, {-3,-9,"Relojera"}, {-9,7,"Comoda"}, {-9,-7,"Estufa"},
}
local function distribute(house)
	local indices = table.clone(house.furniture)
	for i,spot in house.spots do
		local k = random:NextInteger(i,#indices)
		indices[i],indices[k] = indices[k],indices[i]
		spot.container = indices[i]
		spot.position = spot.container.Position + Vector3.new(0,1.98,0)
	end
end

-- Una renovación produce un único resumen. No tapar el aviso de cierre.
local pending
local announceAt=0
local function flush(now)
	if not pending then return end
	if workspace:GetAttribute("RaceOpen") == false then
		-- El aviso de reapertura usa la misma tarjeta durante cuatro segundos.
		announceAt=now+4.3
	elseif now>=announceAt then
		local batch=pending
		pending=nil
		Net.announce(batch)
	end
end
local function announce(house,name,rarity)
	if not pending then
		pending = {kind="rarePart",count=1,part=name,rarity=rarity,zoneIndex=house.zoneIndex,houseIndex=house.index}
		announceAt=os.clock()+.65
	else
		pending.count += 1
		pending.second = pending.second or name
		pending.mixed = pending.mixed or pending.zoneIndex ~= house.zoneIndex
		if GameData.RarityIndex[rarity] > GameData.RarityIndex[pending.rarity] then
			pending.rarity = rarity
		end
	end
end
local visiting={}
local function clearTimer(player,house)
	if visiting[player]~=house then return end
	visiting[player]=nil
	player:SetAttribute("HouseWakeAt",nil)
end

local function getRoot(player)
	local character = player.Character
	return character and character:FindFirstChild("HumanoidRootPart")
end

local TripLog = require(Shared.TripLog)
local trips = {}
local LootClaim = require(script.Parent.LootClaim)
local isInside = LootClaim.inside

local function cancelChase(house)
	local chase = house.chasing
	house.chasing = nil
	if chase and chase.npc then chase.npc.model:Destroy() end
end

-- ---------------------------------------------------------------------------
-- Piezas dentro de la casa
-- ---------------------------------------------------------------------------

-- Forma provisional de cada clase de pieza (DEC-028) hasta que lleguen los
-- modelos de Zadiel (pz_<reloj>_<clase>, ver art/PROMPT_PIEZAS_RELOJ_ZADIEL.md §7.3).
local PIECE_SHAPES = {
	case = { shape = Enum.PartType.Cylinder, size = Vector3.new(0.5, 1.6, 1.6) },
	movement = { shape = Enum.PartType.Cylinder, size = Vector3.new(0.4, 1.2, 1.2) },
	dial = { shape = Enum.PartType.Cylinder, size = Vector3.new(0.15, 1.5, 1.5) },
	hands = { shape = Enum.PartType.Block, size = Vector3.new(0.15, 1.4, 0.25) },
}

-- Crea el objeto robable de un hueco. spot.kind = "piece" (pieza de reloj, por
-- defecto) o "boss" (pieza antigua; solo mientras el Cronómetro está averiado).
local function spawnSpot(house, spot)
	local isPiece = spot.kind ~= "boss"
	local key, partId, name, rarityName, holdTime
	if isPiece then
		key = PlayerLogic.rollPiece(house.zoneIndex, 0, function()
			return random:NextNumber()
		end)
		local info = PlayerLogic.pieceInfo(key)
		name, rarityName, holdTime = info.name, info.rarityName, info.holdTime
	else
		partId = PlayerLogic.rollPart(1, random:NextNumber(), house.zone.weights)
		local info = GameData.Parts[partId]
		name, rarityName, holdTime = info.name, info.rarity, info.holdTime
	end
	local rarityIndex = GameData.RarityIndex[rarityName] or 1

	local item = Instance.new("Part")
	item.Name = name
	item.Anchored = true
	item.CanCollide = false
	item.Color = GameData.RarityColors[rarityName] or Color3.new(1, 1, 1)
	item.Material = Enum.Material.SmoothPlastic
	if isPiece then
		local shape = PIECE_SHAPES[PlayerLogic.pieceInfo(key).classId]
		item.Shape = shape.shape
		item.Size = shape.size
	else
		item.Shape = Enum.PartType.Ball
		item.Size = Vector3.new(1.4, 1.4, 1.4)
	end
	-- Renderizado: solo las piezas Raras o mejores brillan y llevan luz
	if rarityIndex >= 3 then
		item.Material = Enum.Material.Neon
		local light = Instance.new("PointLight")
		light.Range = 8
		light.Color = item.Color
		light.Parent = item
	end
	item.Position = spot.position
	if isPiece then
		item:SetAttribute("Mueble",spot.container.Name)
		item:SetAttribute("ClasePieza",PlayerLogic.pieceInfo(key).classIndex)
		item:SetAttribute("ZonaPieza",house.zoneIndex)
	end
	-- Presentación (ART-015): el cliente resalta las piezas Raras o mejores (Client/Vfx)
	item:SetAttribute("Rarity", rarityName)
	CollectionService:AddTag(item, "PiezaRobable")

	local prompt = Instance.new("ProximityPrompt")
	prompt.ActionText = "Robar"
	prompt.ObjectText = string.format("%s (%s)", name, rarityName)
	prompt.HoldDuration = holdTime
	prompt.MaxActivationDistance = isPiece and 5 or 8
	prompt.RequiresLineOfSight = false
	prompt.Parent = item

	prompt.Triggered:Connect(function(player)
		local data = DataService.get(player)
		local root = getRoot(player)
		local humanoid = root and root.Parent:FindFirstChildOfClass("Humanoid")
		if not data or not humanoid or humanoid.Health <= 0 then return end
		local ok, message = LootClaim.take(house, spot, item, data, root.Position,
			workspace:GetAttribute("RaceOpen") == true, random:NextNumber())
		if not ok then
			if message then Net.notify(player, message, "error") end
			return
		end
		trips[player] = trips[player] or TripLog.start(os.clock())
		TripLog.collect(trips[player],house.zoneIndex)
		item:Destroy()
		Net.notify(player, message, "ok")
		Net.sound(player, "robar")
		DataService.replicate(player)
		-- DEC-029: la pieza no reaparece sola; todas se renuevan al reiniciar la zona
	end)

	item.Parent = house.model
	if isPiece then
		local info = PlayerLogic.pieceInfo(key)
		local model = AssetLibrary.dress(item, string.format("pz_%s_%s", info.watchId, info.classId), {
			facing = spot.container.CFrame.LookVector,
		})
		if model and model:IsA("Model") then
			local _,size = model:GetBoundingBox()
			local scale = 1.58 / math.max(size.X,size.Y,size.Z,.01)
			model:ScaleTo(model:GetScale()*math.clamp(scale,.8,3))
			local center = model:GetBoundingBox()
			model:PivotTo(model:GetPivot() + (item.Position - center.Position))
		end
	else
		AssetLibrary.dress(item, AssetLibrary.PART_ASSETS[partId]) -- arte (DEV-014)
	end
	spot.key = key or partId
	spot.item = item

	-- DEC-029: aviso a todo el servidor si la pieza es Mítica o superior
	if rarityIndex >= Config.ANNOUNCE_MIN_RARITY then
		announce(house,name,rarityName)
	end
end

-- DEC-028: mientras el Cronómetro está averiado, cada casa tiene piezas antiguas
-- extra (engranajes, resortes…) para repararlo. Al terminar, desaparecen.
local bossPartsEnabled = false -- DEV-026: el reinicio de zona también las renueva

function HouseService.setBossParts(enabled)
	bossPartsEnabled = enabled
	for _, house in houses do
		for _, spot in house.bossSpots do
			if spot.item then
				spot.item:Destroy()
				spot.item = nil
			end
			if enabled then
				spawnSpot(house, spot)
			end
		end
	end
end

-- DEC-029: renueva las piezas de todas las casas (al reiniciar la zona de carreras).
function HouseService.resetAll()
	pending=nil
	for _, house in houses do
		cancelChase(house)
		for player in house.visitors do clearTimer(player,house) end
		house.visitors = {}
		distribute(house)
		for _, spot in house.spots do
			if spot.item then
				spot.item:Destroy()
				spot.item = nil
			end
			spawnSpot(house, spot)
		end
	end
	-- DEV-026: si el Cronómetro está averiado, renueva también las piezas antiguas
	if bossPartsEnabled then
		HouseService.setBossParts(true)
	end
end

-- ---------------------------------------------------------------------------
-- Construcción de una casa
-- ---------------------------------------------------------------------------

-- side = -1: casa a la izquierda del camino (puerta mirando a +X); side = 1: a la derecha.
local function buildHouse(parent, zoneIndex, zone, houseIndex, centerZ, side)
	local makePart = WorldService.makePart
	local centerX = side * HOUSE_OFFSET_X
	local frontX = centerX - side * HOUSE_WIDTH / 2
	local backX = centerX + side * HOUSE_WIDTH / 2
	local ownerName = zone.owners[houseIndex] or ("Dueño " .. houseIndex)

	local model = Instance.new("Model")
	model.Name = string.format("Casa%d", houseIndex)

	local wallColor = zone.color
	local function wall(name, size, position)
		makePart({
			Name = name,
			Size = size,
			Position = position,
			Color = wallColor,
			Material = Enum.Material.Brick,
		}).Parent = model
	end

	makePart({
		Name = "Piso",
		Size = Vector3.new(HOUSE_WIDTH, 0.4, HOUSE_DEPTH),
		Position = Vector3.new(centerX, 0.4, centerZ),
		Color = Color3.fromRGB(150, 110, 80),
		Material = Enum.Material.WoodPlanks,
	}).Parent = model

	local halfH = HOUSE_HEIGHT / 2
	wall("ParedFondo", Vector3.new(1, HOUSE_HEIGHT, HOUSE_DEPTH), Vector3.new(backX, halfH, centerZ))
	wall("ParedLado", Vector3.new(HOUSE_WIDTH, HOUSE_HEIGHT, 1), Vector3.new(centerX, halfH, centerZ - HOUSE_DEPTH / 2))
	wall("ParedLado", Vector3.new(HOUSE_WIDTH, HOUSE_HEIGHT, 1), Vector3.new(centerX, halfH, centerZ + HOUSE_DEPTH / 2))
	local segment = (HOUSE_DEPTH - DOOR_WIDTH) / 2
	local segmentOffset = DOOR_WIDTH / 2 + segment / 2
	wall("ParedFrente", Vector3.new(1, HOUSE_HEIGHT, segment), Vector3.new(frontX, halfH, centerZ - segmentOffset))
	wall("ParedFrente", Vector3.new(1, HOUSE_HEIGHT, segment), Vector3.new(frontX, halfH, centerZ + segmentOffset))
	wall(
		"Dintel",
		Vector3.new(1, HOUSE_HEIGHT - DOOR_HEIGHT, DOOR_WIDTH),
		Vector3.new(frontX, DOOR_HEIGHT + (HOUSE_HEIGHT - DOOR_HEIGHT) / 2, centerZ)
	)
	makePart({
		Name = "Techo",
		Size = Vector3.new(HOUSE_WIDTH + 2, 1, HOUSE_DEPTH + 2),
		Position = Vector3.new(centerX, HOUSE_HEIGHT + 0.5, centerZ),
		Color = zone.color:Lerp(Color3.new(0, 0, 0), 0.35),
		Material = Enum.Material.Slate,
	}).Parent = model

	local door = makePart({
		Name = "Puerta",
		Size = Vector3.new(1, DOOR_HEIGHT, DOOR_WIDTH),
		Position = Vector3.new(frontX, DOOR_HEIGHT / 2, centerZ),
		Transparency = 1,
		CanCollide = false,
		CanQuery = false,
	})
	WorldService.makeSign(door, "Casa de " .. ownerName, zone.name, 7, 60) -- ART-015: antes 120
	door.Parent = model
	if zoneIndex == 1 and houseIndex == 1 then
		CollectionService:AddTag(door, "GuideHouse")
		model.ModelStreamingMode = Enum.ModelStreamingMode.Persistent
	end

	local house = {
		zoneIndex = zoneIndex,
		zone = zone,
		model = model,
		ownerName = ownerName,
		index = houseIndex,
		furniture = {},
		min = Vector3.new(centerX - HOUSE_WIDTH / 2, -5, centerZ - HOUSE_DEPTH / 2),
		max = Vector3.new(centerX + HOUSE_WIDTH / 2, HOUSE_HEIGHT, centerZ + HOUSE_DEPTH / 2),
		ownerSpawn = Vector3.new(centerX + side * 6, 0, centerZ),
		doorOutside = Vector3.new(frontX - side * 4, 0, centerZ),
		spots = {},
		bossSpots = {}, -- DEC-028: piezas antiguas durante el Cronómetro
		visitors = {}, -- [Player] = os.clock() al entrar (DEC-024: el dueño despierta a los 30 s)
		chasing = nil,
	}

	-- Arte (DEV-014): la casa mira hacia el camino (la puerta da a -side en X)
	AssetLibrary.dress(model, zone.houseAsset or ("mdl_casa_z" .. zoneIndex), { facing = Vector3.new(-side, 0, 0) })

	for index,offset in FURNITURE do
		local position = Vector3.new(centerX + side * offset[1],1.54,centerZ + offset[2])
		local facing = math.abs(offset[1]) > 6 and Vector3.new(-math.sign(offset[1])*side,0,0) or Vector3.new(0,0,-math.sign(offset[2]))
		local base = makePart({
			Name = "Mueble"..index, Size = Vector3.new(3.75,1.88,1.75),
			Position = position, Color = Color3.fromRGB(91,51,39), Material = Enum.Material.Wood,
		})
		base.CFrame = CFrame.lookAt(position,position+facing)
		base:SetAttribute("Tipo",offset[3])
		base.Parent = model
		table.insert(house.furniture,base)
	end
	for _=1,5 do table.insert(house.spots,{}) end
	distribute(house)
	for _,spot in house.spots do spawnSpot(house,spot) end
	-- Hueco para las piezas antiguas del Cronómetro, en el centro de la casa
	for _ = 1, Config.BOSS_PARTS_PER_HOUSE do
		table.insert(house.bossSpots, { kind = "boss", position = Vector3.new(centerX, 1.5, centerZ), item = nil })
	end

	model.Parent = parent
	table.insert(houses, house)
end

-- ---------------------------------------------------------------------------
-- Persecución
-- ---------------------------------------------------------------------------

-- El dueño despertó (DEC-024): persigue al jugador que se quedó demasiado en su casa.
local function chase(house, player, session)
	local originalCharacter = player.Character
	local zone = house.zone
	local npc = OwnerNpc.create(
		house.ownerName,
		zone.color:Lerp(Color3.new(0, 0, 0), 0.4),
		house.ownerSpawn,
		npcFolder,
		"npc_dueno_z" .. math.min(house.zoneIndex, 5)
	)
	session.npc = npc
	npc.model:SetAttribute("Objetivo",player.UserId)
	npc.model:SetAttribute("Inicio",workspace:GetServerTimeNow()+Config.OWNER_REACTION_SECONDS)
	local route = Pursuit.new(WorldService.ZonesFolder)
	local outsideSpeed = PlayerLogic.ownerSpeed(house.zoneIndex)
	npc.humanoid.WalkSpeed = Config.OWNER_HOUSE_SPEED
	Net.notify(player, string.format("¡%s se despertó y te busca! Sal y corre a la base.", house.ownerName), "error")
	Net.sound(player, "alarma_dueno")

	task.wait(Config.OWNER_REACTION_SECONDS)
	local started = os.clock()
	local result = "gone"
	local data = nil

	while house.chasing == session and npc.model.Parent and player.Character == originalCharacter do
		data = DataService.get(player)
		local root = getRoot(player)
		local character = player.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		if not player.Parent or not data or not root or not humanoid or humanoid.Health <= 0 then
			result = "gone"
			break
		end
		-- Dentro de su casa el dueño es lento; fuera corre como su zona (DEC-024)
		if isInside(house, npc.root.Position) then
			npc.humanoid.WalkSpeed = Config.OWNER_HOUSE_SPEED
		else
			npc.humanoid.WalkSpeed = outsideSpeed
		end
		local origin, target = npc.root.Position, root.Position
		result = Pursuit.resolve(route,origin,target,os.clock()-started,WorldService.isInHub(target))
		if result ~= "moving" then break end
		local fallback
		if isInside(house,origin) and not isInside(house,target) then
			fallback = house.doorOutside
		end
		npc.humanoid:MoveTo(Pursuit.destination(route,origin,target,fallback))
		task.wait(0.1)
	end

	if house.chasing ~= session then return end
	if result == "caught" and data then
		if trips[player] then
			trips[player].zone = nil
			trips[player].mixed = false
		end
		local character = player.Character
		local eject = character and character.PrimaryPart and isInside(house,character.PrimaryPart.Position)
		local loss = Pursuit.confiscate(data)
		local message = house.ownerName .. " te atrapó."
		if loss then
			message ..= " Perdiste " .. loss .. "."
		elseif eject then
			message ..= " Te echó de la casa."
		else
			message ..= " No llevabas botín."
		end
		Net.notify(player,message,"error")
		Net.sound(player,"atrapado")
		if eject then
			character:PivotTo(CFrame.new(house.doorOutside + Vector3.new(0, 3, 0)))
		end
		DataService.replicate(player)
	elseif result == "escaped" then
		Net.notify(player, string.format("%s dejó de perseguirte y volvió a dormir.", house.ownerName), "info")
	end
end

local function startChase(house,player)
	local session = {}
	house.chasing = session
	task.spawn(function()
		local ok,err = pcall(chase,house,player,session)
		if house.chasing == session then
			cancelChase(house)
			house.visitors[player] = nil
			clearTimer(player,house)
		end
		if not ok then warn("[Persecución]",err) end
	end)
end

-- ¿En qué casa está una posición? (para la velocidad dentro de las casas, DEC-024)
function HouseService.houseAt(position)
	for _, house in houses do
		if isInside(house, position) then
			return house
		end
	end
	return nil
end

-- Cuenta el tiempo de cada jugador dentro de cada casa, despierta al dueño a los
-- Config.OWNER_WAKE_SECONDS (DEC-024) y guarda el botín al llegar a la base.
local function tick()
	local now = os.clock()
	flush(now)
	local roots = {}
	for _, player in Players:GetPlayers() do
		roots[player] = getRoot(player)
	end
	for _, house in houses do
		for player in house.visitors do
			local root = roots[player]
			if not player.Parent or not root or not isInside(house, root.Position) then
				house.visitors[player] = nil
				clearTimer(player,house)
			end
		end
		for player, root in roots do
			if isInside(house, root.Position) and not house.visitors[player] then
				house.visitors[player] = now
				visiting[player]=house
				player:SetAttribute("HouseWakeAt",workspace:GetServerTimeNow()+Config.OWNER_WAKE_SECONDS)
			end
		end
		if not house.chasing and workspace:GetAttribute("RaceOpen") == true then
			local player = LootClaim.nextVisitor(house.visitors, now)
			if player then startChase(house, player) end
		end
	end

	DataService.forEach(function(player, data)
		local root = roots[player]
		if not root then return end
		if not WorldService.isInHub(root.Position) then
			if not trips[player] and workspace:GetAttribute("RaceOpen") then
				trips[player] = TripLog.start(now)
			end
			return
		end
		local trip = trips[player]
		trips[player] = nil
		if PlayerLogic.carriedCount(data) == 0 then return end
		local saved, coins = PlayerLogic.depositLoot(data)
		local result = TripLog.finish(trip,now,saved,coins,workspace:GetAttribute("RaceOpen") == false)
		Metrics.deposit(player,result)
		if result then Net.Announce:FireClient(player,result) end
		local amount = coins > 0 and "  +" .. PlayerLogic.formatBig(coins) .. " monedas" or ""
		local elapsed = result and string.format("  ·  %.1f s",result.seconds) or ""
		Net.notify(player,"Guardado  +"..PlayerLogic.piecesText(saved)..amount..elapsed,"ok")
		Net.sound(player, "guardar_botin")
		DataService.replicate(player)
	end)
end

-- Caer o reiniciar con botín encima también lo pierde (evita escapar reiniciando).
local function watchDeaths(player)
	player.CharacterAdded:Connect(function(character)
		local humanoid = character:WaitForChild("Humanoid", 10)
		if not humanoid then
			return
		end
		humanoid.Died:Connect(function()
			trips[player] = nil
			local data = DataService.get(player)
			if data and PlayerLogic.carriedCount(data) > 0 then
				local loss = Pursuit.confiscate(data)
				if loss then Net.notify(player,"Al caer perdiste " .. loss .. ".","error") end
				DataService.replicate(player)
			end
		end)
	end)
end

function HouseService.init()
	npcFolder = Instance.new("Folder")
	npcFolder.Name = "Duenos"
	npcFolder.Parent = WorldService.Folder

	for zoneIndex, zone in GameData.Zones do
		local zoneModel = WorldService.ZonesFolder:FindFirstChild(string.format("Zona%d_%s", zoneIndex, zone.id))
		local houseIndex = 0
		-- DEC-024: una fila al inicio y otra al fondo de la zona (más lejos cuanto más larga)
		for _, rowZ in RoutePlan.rows(zoneIndex) do
			for _, side in { -1, 1 } do
				houseIndex += 1
				buildHouse(zoneModel, zoneIndex, zone, houseIndex, rowZ, side)
			end
		end
	end

	Players.PlayerRemoving:Connect(function(player) trips[player] = nil end)
	Players.PlayerAdded:Connect(watchDeaths)
	for _, player in Players:GetPlayers() do
		watchDeaths(player)
	end

	task.spawn(function()
		while true do
			task.wait(0.2)
			tick()
		end
	end)
end

return HouseService

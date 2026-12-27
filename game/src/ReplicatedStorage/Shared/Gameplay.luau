-- DEV-028. Recomendaciones de solo lectura. El servidor valida el armado.
local Data = require(script.Parent.GameData)
local Logic = require(script.Parent.PlayerLogic)
local Gameplay = {}

-- Contar clases distintas evita sugerir un modelo por tener muchas cajas iguales.
function Gameplay.suggestTarget(state)
	local seen, scores = {}, {}
	for key, count in state.pieces do
		local id, slot = Logic.parsePieceKey(key)
		if id and count > 0 then
			seen[id] = seen[id] or {}
			if not seen[id][slot] then
				seen[id][slot] = true
				scores[id] = (scores[id] or 0) + 1
			end
		end
	end
	local best, score = 1, -1
	for i,id in Data.WatchOrder do
		local available = not Data.Watches[id].needsLegacy or (state.parts.legacy or 0) > 0
		if available and (scores[id] or 0) > score then
			best, score = i, scores[id] or 0
		end
	end
	return best
end

-- Mantener la selección manual. Entre equivalentes reservar las rarezas altas.
function Gameplay.prepare(pieces, target, selected)
	local slots = table.clone(selected)
	local choices = {}
	for key,count in pieces do
		local id, slot, rank = Logic.parsePieceKey(key)
		if id and count > 0 and not slots[slot] then
			local priority = rank + (id == target and 0 or #Data.Rarities)
			local prev = choices[slot]
			if not prev or priority < prev.priority or (priority == prev.priority and key < prev.key) then
				choices[slot] = {key=key,priority=priority}
			end
		end
	end
	local missing = {}
	for i,class in Data.PieceClasses do
		if not slots[i] then
			if choices[i] then slots[i] = choices[i].key
			else table.insert(missing,class.name) end
		end
	end
	if #missing > 0 then return nil,missing end
	return slots,missing
end

-- Los objetivos de venta y exposición también necesitan una ruta de recuperación
-- si el jugador ya vendió o colocó su último reloj.
function Gameplay.objective(state)
	local tutorial = state.tutorial
	local step = tutorial and Data.Tutorial[tutorial.index]
	if state.carriedCount > 0 and (step or state.carriedCount >= state.carryCapacity or state.freeSpace <= 0) then
		return "home", "Vuelve a la base para guardar tu botín"
	end
	if not step then return nil end
	if step.id == "collect" or step.id == "craft" or step.id == "sell" or step.id == "display" then
		if step.id == "sell" or step.id == "display" then
			if next(state.watches) then return step.guide,step.text end
			if step.id == "sell" and next(state.museum) then
				return "plot", "Retira un reloj de la vitrina para venderlo"
			end
		end
		local have = {}
		for key,count in state.pieces do
			local _, slot = Logic.parsePieceKey(key)
			if slot and count > 0 then have[slot] = true end
		end
		local need, names = {}, {}
		for i,class in Data.PieceClasses do
			if not have[i] then
				need[i] = true
				table.insert(names,class.name)
			end
		end
		if #names == 0 and step.id ~= "collect" then
			return "workshop", "Tienes las cuatro clases. Arma un reloj en tu mesa"
		end
		if state.freeSpace <= 0 then
			return "shop", "Mochila llena. Vende piezas repetidas en la tienda"
		end
		if state.highestZone < 1 then return "treadmill", "Entrena para entrar en la primera zona" end
		local text = #names == 0 and step.text or ("Busca en las casas: "..table.concat(names,", "))
		return "house",text,need
	end
	return step.guide,step.text
end

-- Redondear una sola vez sobre el lote, como en PlayerLogic.sell.
function Gameplay.saleQuote(base,amount,multiplier)
	return math.floor(base * amount * multiplier)
end

-- DEV-033. El cálculo usa las mismas reglas de venta, suerte y ciclos
-- de pago que usa el servidor. Nunca modifica el inventario del jugador.
function Gameplay.displayQuote(view, incoming, outgoing)
	local info = Logic.watchInfo(incoming)
	if not info or (view.watches[incoming] or 0) < 1 then return nil end
	local counts = table.clone(view.museum)
	if outgoing then
		if incoming == outgoing or (counts[outgoing] or 0) < 1 then return nil end
		counts[outgoing] -= 1
	elseif view.museumCount >= view.museumSlots then
		return nil
	end
	counts[incoming] = (counts[incoming] or 0) + 1
	local projected = {museum = counts}
	local perMinute = Logic.watchIncomePerMinute(incoming) * view.coinMultiplier
	local delta = perMinute - (outgoing and Logic.watchIncomePerMinute(outgoing) * view.coinMultiplier or 0)
	return {
		sale = Gameplay.saleQuote(info.sell, 1, view.coinMultiplier),
		delta = delta,
		perMinute = perMinute,
		total = view.museumIncomePerMinute + delta,
		luck = Logic.plotLuck(projected),
	}
end

return Gameplay

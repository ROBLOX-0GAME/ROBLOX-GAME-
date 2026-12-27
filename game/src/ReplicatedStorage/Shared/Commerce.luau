-- DEV-030. Lógica pura de catálogo, procedencia y persistencia.
local Data = require(script.Parent.GameData)
local Config = require(script.Parent.Config)
local Commerce = {}

function Commerce.quote(info)
	if type(info) ~= "table" or info.IsForSale ~= true then return nil end
	local p = info.PriceInRobux
	if type(p) == "number" and p > 0 and p < math.huge and p % 1 == 0 then return p end
	return nil
end

function Commerce.randomAllowed(policy)
	return type(policy) == "table" and policy.ArePaidRandomItemsRestricted == false
end

function Commerce.productBlock(data, key, allowed)
	local item = Data.Products[key]
	if not item then return "No disponible" end
	if (item.spins or item.egg) and not allowed then return "No disponible" end
	if item.spins and data.spin.extra + item.spins > Config.MAX_EXTRA_SPINS then return "Giros al máximo" end
	if item.egg and (data.capsules[item.egg] or 0) >= Config.MAX_CAPSULES then return "Cápsulas al máximo" end
	return nil
end

-- Los saldos históricos de perfiles con compras no distinguen su procedencia.
-- Se conservan íntegros para compras directas. Los premios nuevos quedan separados.
function Commerce.reconcile(data)
	local legacy = #data.receipts > 0
	local function count(value, total)
		if value == nil then return legacy and total or 0 end
		if type(value) ~= "number" or value ~= value then return total end
		return math.clamp(math.floor(value), 0, total)
	end
	data.paidCoins = count(data.paidCoins, data.coins)
	local old = type(data.paidCapsules) == "table" and data.paidCapsules or {}
	data.paidCapsules = {}
	for id, n in data.capsules do
		data.paidCapsules[id] = id == "cosmic" and n or count(old[id], n)
	end
end

function Commerce.freeCapsules(data, id)
	return math.max(0, (data.capsules[id] or 0) - (data.paidCapsules[id] or 0))
end

function Commerce.spend(data, cost, randomItem)
	-- Las compras directas gastan saldo comprado primero. La ruleta y el
	-- criadero consumen premios ganados primero.
	data.coins -= cost
	data.paidCoins = randomItem and math.min(data.paidCoins, data.coins) or math.max(0, data.paidCoins - cost)
end

-- Una entrega en memoria queda pendiente hasta que el mismo perfil se guarde.
-- Si vuelve el recibo se reintenta el guardado sin volver a conceder el premio.
local pending = setmetatable({}, {__mode = "k"})
function Commerce.deliver(data, id, key, logic, save)
	local jobs = pending[data] or {}
	local job = jobs[id]
	if job and job.busy then return false end
	if not job then
		if logic.hasReceipt(data, id) then return true end
		if Commerce.productBlock(data, key, true) then return false end
		if #data.receipts >= Config.MAX_RECEIPTS and jobs[data.receipts[1]] then return false end
		local ok, message = logic.grantProduct(data, key)
		if not ok then return false end
		logic.addReceipt(data, id)
		job = {id = id, message = message}
		jobs[id] = job
		pending[data] = jobs
	end
	job.busy = true
	local ok, saved = pcall(save)
	job.busy = false
	if not ok or saved ~= true then return false end
	jobs[id] = nil
	return true, job.message
end

return Commerce

-- Consultar en el cliente conserva la cotización que Roblox asigna al jugador.
local Marketplace = game:GetService("MarketplaceService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Config = require(Shared.Config)
local Commerce = require(Shared.Commerce)
local Kit = require(script.Parent.Kit)
local Prices = {}
local cache = {}
local queue = {}
local running = 0

local function worker()
	while #queue > 0 do
		local entry = table.remove(queue, 1)
		local ok, info = pcall(Marketplace.GetProductInfoAsync, Marketplace, entry.id, entry.kind)
		entry.price = ok and Commerce.quote(info) or nil
		entry.expires = os.clock() + (entry.price and 300 or 15)
		entry.loading = false
		for _, updateButton in entry.bindings do updateButton() end
	end
	running -= 1
end

-- Una sola consulta por artículo, incluso al alternar entre tienda y ruleta.
function Prices.bind(button, key, pass, label, color)
	local id = (pass and Config.GAMEPASS_IDS or Config.PRODUCT_IDS)[key] or 0
	local entry = cache[key]
	if not entry then
		entry = {id = id, kind = pass and Enum.InfoType.GamePass or Enum.InfoType.Product,
			expires = 0, bindings = {}}
		cache[key] = entry
	end
	local block = "Consultar"
	local function paint()
		local ready = not block and not entry.loading and entry.price ~= nil
		button.Text = block or (entry.loading and "Consultando…") or
			(ready and label .. " · " .. entry.price .. " R$" or "No disponible")
		Kit.enable(button, ready, color)
	end
	entry.bindings[button] = paint
	button.Destroying:Once(function() entry.bindings[button] = nil end)
	return function(state, busy)
		block = nil
		if pass and state.passes[key] then
			block = "Comprado"
		elseif id <= 0 then
			block = "Próximamente"
		elseif not pass then
			block = Commerce.productBlock(state, key, state.randomAllowed)
			if state.canPurchase ~= true then block = "Compra en pausa" end
		end
		if busy then block = "Girando…" end
		if not block and not entry.loading and os.clock() >= entry.expires then
			entry.loading = true
			table.insert(queue, entry)
			if running < 3 then
				running += 1
				task.defer(worker)
			end
		end
		paint()
	end
end

return Prices

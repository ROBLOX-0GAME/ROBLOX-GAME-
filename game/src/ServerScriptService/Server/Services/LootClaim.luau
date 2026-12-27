-- QA-002. Reglas de una casa compartida. No ceder la ejecución entre validar
-- la identidad del objeto y retirar la referencia que comparten los visitantes.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Config = require(Shared.Config)
local Logic = require(Shared.PlayerLogic)

local Claim = {}

function Claim.inside(house, point)
	local low, high = house.min, house.max
	return point.X >= low.X and point.X <= high.X
		and point.Y >= low.Y and point.Y <= high.Y
		and point.Z >= low.Z and point.Z <= high.Z
end

function Claim.nextVisitor(visitors, now)
	local oldest, first
	for visitor, entered in visitors do
		if now - entered < Config.OWNER_WAKE_SECONDS then continue end
		if not oldest or entered < oldest or (entered == oldest and visitor.UserId < first.UserId) then
			oldest, first = entered, visitor
		end
	end
	return first
end

function Claim.take(house, spot, item, data, position, open, roll)
	if not open or spot.item ~= item or not item.Parent then return false end
	if not Claim.inside(house, position) or (position-item.Position).Magnitude > Config.INTERACT_DISTANCE then
		return false
	end
	local zone = house.zone
	if not Logic.canEnterZone(data, house.zoneIndex) then
		return false, string.format("Necesitas velocidad %s para robar en %s.", Logic.formatBig(zone.minSpeed), zone.name)
	end
	local steal = spot.kind == "boss" and Logic.stealPart or Logic.stealPiece
	local ok, message = steal(data, spot.key, roll, zone.lootCoins)
	if ok then spot.item = nil end
	return ok, message
end

return Claim

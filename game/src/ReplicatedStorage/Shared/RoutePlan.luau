-- DEV-034. El mapa y la guía comparten las mismas medidas en studs.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Config = require(Shared.Config)
local GameData = require(Shared.GameData)

local RoutePlan = {}
RoutePlan.bounds = {}
RoutePlan.width = 26
RoutePlan.offset = 48
RoutePlan.depth = 24
local z = 30
for index in GameData.Zones do
	local depth = math.floor(Config.ZONE_BASE_DEPTH * Config.ZONE_DEPTH_GROWTH ^ (index - 1))
	RoutePlan.bounds[index] = {z, z + depth}
	z += depth + Config.ZONE_GAP
end

function RoutePlan.rows(index)
	local bounds = RoutePlan.bounds[index]
	return {bounds[1] + 35, math.max(bounds[1] + 95, bounds[2] - 35)}
end

local front = RoutePlan.offset - RoutePlan.width / 2

function RoutePlan.trip(index, speed)
	return math.ceil(2 * (RoutePlan.rows(index)[1] - Config.HUB_MAX_Z + front) / math.max(1, speed))
end

function RoutePlan.exit(p)
	local x = math.abs(p.X)
	if x < front or x > front + RoutePlan.width then return nil end
	for i, bounds in RoutePlan.bounds do
		if p.Z >= bounds[1] and p.Z <= bounds[2] then
			for _, row in RoutePlan.rows(i) do
				if math.abs(p.Z - row) <= RoutePlan.depth / 2 then
					return Vector3.new(math.sign(p.X) * (front - 6), 2, row)
				end
			end
		end
	end
	return nil
end

function RoutePlan.homeTime(p, speed)
	local door = RoutePlan.exit(p)
	local start = door or p
	local inside = door and (door - p).Magnitude / math.min(Config.HOUSE_WALKSPEED, speed) or 0
	return inside + (math.abs(start.X) + math.max(0, start.Z - Config.HUB_MAX_Z)) / speed
end

function RoutePlan.resolve(s, choice, inBase)
	if not choice or not s.introDone or s.settings.guide == 0 then return nil end
	if choice == "home" then return not inBase and "home" or nil end
	if s.carriedCount >= s.carryCapacity or s.freeSpace == 0 then
		return s.carriedCount > 0 and not inBase and "home" or nil
	end
	if RoutePlan.bounds[choice] and choice <= s.highestZone then return choice end
	return nil
end

-- Ángulo horario en pantalla. La proyección horizontal evita depender de la inclinación.
function RoutePlan.bearing(right, delta)
	local flat = Vector3.new(right.X,0,right.Z)
	local along = Vector3.new(delta.X,0,delta.Z)
	if flat.Magnitude < .001 or along.Magnitude < .1 then return nil end
	local ahead = Vector3.new(flat.Z,0,-flat.X)
	return math.deg(math.atan2(along:Dot(flat),along:Dot(ahead)))
end

return RoutePlan

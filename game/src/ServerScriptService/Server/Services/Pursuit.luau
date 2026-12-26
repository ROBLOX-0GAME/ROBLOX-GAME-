-- DEV-029. El servidor resuelve la captura antes de ordenar el siguiente movimiento.
local PathfindingService = game:GetService("PathfindingService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Config = require(ReplicatedStorage.Shared.Config)
local PlayerLogic = require(ReplicatedStorage.Shared.PlayerLogic)
local Pursuit = {}

-- Mostrar la misma estimación que el HUD antes de vaciar la carga en tránsito.
function Pursuit.confiscate(data)
	local coins = math.floor((data.carriedCoins or 0) * PlayerLogic.coinMultiplier(data))
	local count = PlayerLogic.loseLoot(data)
	if count == 0 then return nil end
	local description = PlayerLogic.piecesText(count)
	if coins > 0 then
		description ..= " y " .. PlayerLogic.formatBig(coins) .. (coins == 1 and " moneda" or " monedas")
	end
	return description
end

function Pursuit.new(geometry)
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Include
	params.FilterDescendantsInstances = { geometry }
	params.RespectCanCollide = true
	return { params = params, nextPlan = 0, cursor = 1 }
end

local function clear(state, origin, delta)
	return delta.Magnitude < .001 or workspace:Raycast(origin, delta, state.params) == nil
end

function Pursuit.resolve(state, origin, target, elapsed, safe)
	local delta = target - origin
	if safe or elapsed >= Config.CHASE_MAX_SECONDS or delta.Magnitude > Config.CHASE_LOSE_DISTANCE then
		return "escaped"
	end
	if delta.Magnitude <= Config.CATCH_DISTANCE and clear(state, origin, delta) then
		return "caught"
	end
	return "moving"
end

local function horizontal(delta)
	return Vector3.new(delta.X, 0, delta.Z)
end

-- No bloquear las verificaciones de captura mientras Roblox calcula una ruta.
local function plan(state, origin, target)
	state.busy = true
	state.goal = target
	state.nextPlan = os.clock() + .8
	local version = state.version
	task.spawn(function()
		local path = PathfindingService:CreatePath({
			AgentRadius = 2, AgentHeight = 5, AgentCanJump = false, WaypointSpacing = 4,
		})
		local ok = pcall(function() path:ComputeAsync(origin, target) end)
		if ok and path.Status == Enum.PathStatus.Success and state.version == version then
			state.points = path:GetWaypoints()
			state.cursor = 2
		end
		path:Destroy()
		state.busy = false
	end)
end

function Pursuit.destination(state, origin, target, fallback)
	local delta = target - origin
	-- Además del centro, comprobar el ancho de los hombros para no rozar las esquinas.
	local side = Vector3.new(-delta.Z, 0, delta.X)
	if side.Magnitude > .01 then side = side.Unit * 1.05 end
	if clear(state,origin,delta) and clear(state,origin+side,delta) and clear(state,origin-side,delta) then
		if state.goal then
			state.version = (state.version or 0) + 1
			state.goal, state.points = nil, nil
		end
		return target
	end
	local points = state.points
	while points and points[state.cursor] and horizontal(points[state.cursor].Position-origin).Magnitude < 2 do
		state.cursor += 1
	end
	local nextPoint = points and points[state.cursor]
	local moved = not state.goal or horizontal(target - state.goal).Magnitude > 5
	if not state.busy and os.clock() >= state.nextPlan and (moved or not nextPoint or os.clock() >= state.nextPlan + 1) then
		plan(state,origin,target)
	end
	if nextPoint then return nextPoint.Position end
	return fallback or target
end

return Pursuit

-- DEV-032. El tiempo estimado supone que no cambia el equipo ni la caminadora.
local Config = require(script.Parent.Config)
local Data = require(script.Parent.GameData)
local Progress = {}

function Progress.elapsed(started, now)
	local interval = Config.TRAIN_TICK_SECONDS
	return math.floor(math.max(0, now - started) / interval) * interval
end

function Progress.nextZone(view, upgrade)
	local index = view.highestZone + 1
	local zone = Data.Zones[index]
	if not zone then return nil end
	local base = index == 1 and Config.START_SPEED or Data.Zones[index - 1].minSpeed
	local rate = view.trainPerSecond * view.speedMultiplier
	if upgrade then rate *= Data.Upgrades.treadmill.step end
	local missing = math.max(0, zone.minSpeed - view.speed)
	local tick = Config.TRAIN_TICK_SECONDS
	local seconds = math.ceil(missing / (rate * tick)) * tick
	return {
		index = index,
		name = zone.name,
		target = zone.minSpeed,
		rate = rate,
		seconds = seconds,
		fraction = math.clamp((view.speed - base) / (zone.minSpeed - base), 0, 1),
	}
end

function Progress.duration(seconds)
	seconds = math.ceil(seconds)
	if seconds >= 86400 then return string.format("%d d %d h", seconds // 86400, seconds // 3600 % 24) end
	if seconds >= 3600 then return string.format("%d h %02d min", seconds // 3600, seconds // 60 % 60) end
	if seconds >= 60 then return string.format("%d min %02d s", seconds // 60, seconds % 60) end
	return string.format("%d s", seconds)
end

return Progress

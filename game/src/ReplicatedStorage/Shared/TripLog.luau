-- DEV-035. Un recorrido desde la salida hasta el depósito. No concede premios.
local TripLog = {}

function TripLog.start(now)
	return {started=now}
end

function TripLog.collect(trip, index)
	trip.mixed = trip.mixed or (trip.zone ~= nil and trip.zone ~= index)
	trip.zone = trip.zone or index
end

function TripLog.finish(trip, now, count, coins, closed)
	if not trip or trip.finished or count <= 0 then return nil end
	trip.finished = true
	if not trip.zone then return nil end
	return {
		kind="trip", zone=trip.zone, mixed=trip.mixed, closed=closed,
		seconds=math.max(0,now-trip.started), count=count, coins=coins,
	}
end

function TripLog.record(log, result)
	table.insert(log,1,result)
	if #log > 5 then table.remove(log) end
end

-- Media ponderada por piezas. El reinicio puede acortar artificialmente un regreso.
function TripLog.average(log)
	local seconds,count = 0,0
	for _,result in log do
		if not result.closed then
			seconds += result.seconds
			count += result.count
		end
	end
	return count > 0 and seconds / count or nil
end

return TripLog

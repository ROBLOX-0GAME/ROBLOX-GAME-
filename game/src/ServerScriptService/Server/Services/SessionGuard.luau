-- Un identificador por carga, incluso al reconectar al mismo servidor.
local Guard = {}
function Guard.claim(stored, token, now, ttl, reconcile)
	local lock = type(stored)=="table" and stored.lock
	if type(lock)=="table" and lock.job~=token and now-(tonumber(lock.time) or 0)<ttl then return nil end
	local raw = type(stored)=="table" and stored.data or nil
	return {data=reconcile(raw),lock={job=token,time=now}}
end
function Guard.write(stored, token, now, data, release)
	-- Una sesión anterior nunca puede recuperar el control mediante un autoguardado.
	if type(stored)~="table" or type(stored.lock)~="table" or stored.lock.job~=token then return nil end
	local updated={data=data}
	if not release then updated.lock={job=token,time=now} end
	return updated
end
return Guard

-- DEV-039. Eventos agregables desde el servidor, sin campos de texto del jugador.
local Analytics=game:GetService("AnalyticsService")
local studio=game:GetService("RunService"):IsStudio()
local names={"Entrenar","Recoger","Armar","Vender y exhibir","Mejorar"}
local Metrics={}
local sessions={}
local function send(player,kind,name,value)
	if studio then return end
	task.spawn(function()
		local ok=pcall(function()
			if kind=="step" then
				Analytics:LogOnboardingFunnelStepEvent(player,value,name)
			else
				Analytics:LogCustomEvent(player,name,value)
			end
		end)
		if not ok then warn("[Metrics] Evento omitido",name) end
	end)
end
function Metrics.start(player,data)
	if sessions[player] then return end
	sessions[player]={start=time(),nextStep=data.tutorial}
	send(player,"custom",data.lastSeen>0 and "ReturningSession" or "FirstSession",1)
end
function Metrics.steps(session,nextStep,emit)
	while session.nextStep<math.min(nextStep,7) do
		local i=session.nextStep
		session.nextStep+=1
		if i~=4 then emit(i>4 and i-1 or i) end
	end
end
function Metrics.update(player,data)
	local s=sessions[player]
	if s then Metrics.steps(s,data.tutorial,function(i) send(player,"step",names[i],i) end) end
end
function Metrics.deposit(player,result)
	if not result or result.count<=0 then return end
	send(player,"custom","PiecesDeposited",result.count)
	if not result.closed and not result.mixed then
		send(player,"custom","TripSecondsZ"..result.zone,result.seconds)
		send(player,"custom","TripPiecesZ"..result.zone,result.count)
	end
end
function Metrics.finish(player)
	local s=sessions[player]
	sessions[player]=nil
	if s then send(player,"custom","SessionSeconds",math.max(0,time()-s.start)) end
end
return Metrics

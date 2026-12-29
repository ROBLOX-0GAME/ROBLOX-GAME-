-- Diagnóstico local sin remotos de producción.
local run=game:GetService("RunService")
if not run:IsStudio() then return end
task.spawn(function()
	local remote=game.ReplicatedStorage:WaitForChild("BetaRace",20)
	if not remote then return end
	remote.OnClientEvent:Connect(function(id) remote:FireServer(id) end)
	remote:FireServer(0)
end)
local stats=game:GetService("Stats")
task.wait(5)
local frames,elapsed={},0
run.PreRender:Connect(function(dt)
	elapsed+=dt
	table.insert(frames,dt*1000)
	if elapsed<10 then return end
	table.sort(frames)
	local fps=#frames/elapsed
	local p95=frames[math.ceil(#frames*.95)]
	local mb=stats:GetTotalMemoryUsageMb()
	script:SetAttribute("FPS",math.round(fps))
	script:SetAttribute("P95ms",math.round(p95*10)/10)
	script:SetAttribute("MB",math.round(mb))
	table.clear(frames)
	elapsed=0
end)

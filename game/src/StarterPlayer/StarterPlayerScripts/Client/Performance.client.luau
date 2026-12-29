-- Diagnóstico local sin remotos de producción.
local run=game:GetService("RunService")
if not run:IsStudio() then return end
task.spawn(function()
	local remote=game.ReplicatedStorage:WaitForChild("BetaRace",20)
	if not remote then return end
	remote.OnClientEvent:Connect(function(id)
		if id=="inspect" then
			for _=1,80 do
				for _,other in game.Players:GetPlayers() do
					if other==game.Players.LocalPlayer then continue end
					local folder=other.Character and other.Character:FindFirstChild("Mascotas")
					if other:GetAttribute("VIP") and folder and folder:FindFirstChildWhichIsA("BasePart") then
						remote:FireServer("visible")
						return
					end
				end
				task.wait(.1)
			end
		elseif id=="leave" then
			local test=game:GetService("StudioTestService")
			if test:CanLeaveTest() then test:LeaveTest() end
		else remote:FireServer(id) end
	end)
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

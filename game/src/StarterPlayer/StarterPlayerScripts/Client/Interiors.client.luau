-- ART-030. El servidor decide cuándo despertar. El cliente solo dibuja el reloj.
local run=game:GetService("RunService")
local player=game:GetService("Players").LocalPlayer
local panel=Instance.new("ScreenGui")
panel.Name="TiempoDeBusqueda"
panel.ResetOnSpawn=false
panel.DisplayOrder=9
panel.Enabled=false
panel.Parent=player:WaitForChild("PlayerGui")
local label=Instance.new("TextLabel")
label.AnchorPoint=Vector2.new(.5,0)
label.Position=UDim2.fromScale(.5,.018)
label.Size=UDim2.new(.42,0,0,33)
label.BackgroundColor3=Color3.fromRGB(16,36,67)
label.Font=Enum.Font.GothamBold
label.TextScaled=true
label.Parent=panel
local limit=Instance.new("UISizeConstraint",label)
limit.MaxSize=Vector2.new(272,33)
local size=Instance.new("UITextSizeConstraint",label)
size.MaxTextSize=16
Instance.new("UICorner",label).CornerRadius=UDim.new(0,12)
local line=Instance.new("UIStroke",label)
line.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
line.Thickness=2
local bar=Instance.new("Frame",label)
bar.BorderSizePixel=0
bar.Position=UDim2.fromScale(.06,.86)
local ReplicatedStorage=game:GetService("ReplicatedStorage")
local config=require(ReplicatedStorage.Shared.Config)
local elapsed,frames=0,0
local nextRefresh=0
local slow,fast=0,0
-- DEV-029. Solo el objetivo del dueño ve el aviso. La captura se decide en el servidor.
local map = workspace:WaitForChild("Mapa")
local owners = map:WaitForChild("Duenos")
local function nearestOwner()
	local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if not root then return nil end
	local distance, starts
	for _,owner in owners:GetChildren() do
		if owner:GetAttribute("Objetivo") ~= player.UserId then continue end
		local npc = owner:FindFirstChild("HumanoidRootPart")
		if not npc then continue end
		local d = (npc.Position - root.Position).Magnitude
		if not distance or d < distance then
			distance, starts = d, owner:GetAttribute("Inicio")
		end
	end
	return distance, starts
end

local function refresh()
	local deadline = player:GetAttribute("HouseWakeAt")
	local distance, starts = nearestOwner()
	panel.Enabled = deadline ~= nil or distance ~= nil
	if not panel.Enabled then return end
	local now = workspace:GetServerTimeNow()
	local fraction, color, message
	if distance then
		local close = distance <= config.CATCH_DISTANCE * 3
		fraction = 1 - math.clamp((distance-config.CATCH_DISTANCE)/(config.CHASE_LOSE_DISTANCE-config.CATCH_DISTANCE),0,1)
		color = close and Color3.fromRGB(255,123,105) or Color3.fromRGB(255,198,92)
		if starts and starts > now then
			message = "¡Despertó! Sal de la casa"
		elseif close then
			message = "¡Muy cerca! Corre a la base"
		else
			message = "En persecución · Vuelve a la base"
		end
		if deadline and deadline > now then
			message = (close and "¡Muy cerca!" or "Te persiguen").." · Otra casa "..math.ceil(deadline-now).." s"
		end
	else
		local left = math.clamp(deadline-now,0,config.OWNER_WAKE_SECONDS)
		fraction = left/config.OWNER_WAKE_SECONDS
		color = left<=10 and Color3.fromRGB(255,148,102) or Color3.fromRGB(127,244,239)
		message = left<=0 and "¡Sal de la casa!" or (left<=10 and "¡Alerta!  " or "Dormido  ·  ")..math.ceil(left).." s"
	end
	label.TextColor3, line.Color, bar.BackgroundColor3 = color,color,color
	bar.Size=UDim2.fromScale(.88*fraction,.055)
	label.Text=message
end
player:GetAttributeChangedSignal("HouseWakeAt"):Connect(refresh)
refresh()
run.Heartbeat:Connect(function(dt)
	elapsed+=dt
	frames+=1
	if elapsed>=nextRefresh then
		refresh()
		nextRefresh=elapsed+.1
	end
	if elapsed<2 then return end
	local fps=frames/elapsed
	slow=fps<29 and slow+1 or 0
	fast=fps>47 and fast+1 or 0
	if slow>=2 then script.Parent:SetAttribute("ReducirDetalle",true)
	elseif fast>=6 then script.Parent:SetAttribute("ReducirDetalle",false) end
	elapsed,frames,nextRefresh=0,0,0
end)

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
local ReplicatedStorage=game:GetService("ReplicatedStorage")\nlocal duration=require(ReplicatedStorage.Shared.Config).OWNER_WAKE_SECONDS
local elapsed,frames=0,0
local slow,fast=0,0
local function refresh()
	local deadline=player:GetAttribute("HouseWakeAt")
	panel.Enabled=deadline~=nil
	if not deadline then return end
	local left=math.clamp(deadline-workspace:GetServerTimeNow(),0,duration)
	local color=left<=10 and Color3.fromRGB(255,148,102) or Color3.fromRGB(127,244,239)
	label.TextColor3=color
	line.Color=color
	bar.BackgroundColor3=color
	bar.Size=UDim2.fromScale(.88*left/duration,.055)
	label.Text=left<=0 and "¡Despertó! Sal de la casa" or
		(left<=10 and "¡Alerta!  " or "Dormido  ·  ")..math.ceil(left).." s"
end
player:GetAttributeChangedSignal("HouseWakeAt"):Connect(refresh)
refresh()
run.Heartbeat:Connect(function(dt)
	elapsed+=dt
	frames+=1
	if frames%5==0 and panel.Enabled then refresh() end
	if elapsed<2 then return end
	local fps=frames/elapsed
	slow=fps<29 and slow+1 or 0
	fast=fps>47 and fast+1 or 0
	if slow>=2 then script.Parent:SetAttribute("ReducirDetalle",true)
	elseif fast>=6 then script.Parent:SetAttribute("ReducirDetalle",false) end
	elapsed,frames=0,0
end)

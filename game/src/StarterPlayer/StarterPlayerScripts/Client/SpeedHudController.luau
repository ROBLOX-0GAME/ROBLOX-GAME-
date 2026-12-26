local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Input=game:GetService("UserInputService")
local player=game:GetService("Players").LocalPlayer
local Config=require(Shared.Config)
local K=require(script.Parent.Kit)
local Speed={}

function Speed.new(ctx)
	local self={}
	local bar=K.frame(ctx.gui,"Marcha",0,0,186,52,K.panel,13,K.brass)
	bar.AnchorPoint=Vector2.new(0,1)
	local scale=K.make("UIScale",bar)
	local function resize()
		local v=ctx.gui.AbsoluteSize
		scale.Scale=math.clamp(v.X/1100,.65,1.12)*ctx.modals.zoom
		bar.Position=UDim2.new(0,12,1,Input.TouchEnabled and -math.min(146,v.Y*.38) or -16)
	end
	ctx.gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(resize)
	K.image(bar,"Bolt",6,6,40)
	local actual=K.text(bar,"—",49,5,82,42,20,K.teal)
	local dial=K.icon(bar,"SpeedDial",K.at(138,4),K.at(44,44),true)
	dial.Name="SpeedDialButton"
	dial.Activated:Connect(function() ctx.toggle("speed") end)
	local box=ctx.modals:window("speed","Marcha en la base","SpeedDial",372,268,true)
	local value=K.text(box,"",16,62,340,30,20,K.teal)
	local track=K.frame(box,"Slider",29,94,314,40)
	track.Active=true
	K.frame(track,"Rail",0,16,314,8,K.edge,4)
	local fill=K.frame(track,"Avance",0,16,0,8,K.teal,4)
	local knob=K.frame(track,"Cursor",0,20,24,24,K.gold,12,K.brass)
	knob.AnchorPoint=Vector2.new(.5,.5)
	local lo=Config.BASE_WALKSPEED
	local hi,current,locked,drag,preview=lo,lo,false,nil,lo
	local buttons={}
	local lock=K.button(box,"Fijar velocidad",16,211,340,42,K.blue,function()
		ctx.request("setSetting","lockSpeed",locked and 0 or 1)
	end)
	local function paint(n)
		preview=math.clamp(math.round(n),lo,hi)
		local t=(preview-lo)/math.max(1,hi-lo)
		knob.Position=UDim2.fromScale(t,.5)
		fill.Size=UDim2.new(t,0,0,8)
		value.Text=preview.." / "..hi.." studs/s"
		for delta,b in buttons do K.enable(b,not locked and math.clamp(preview+delta,lo,hi)~=preview,K.blue) end
		lock.Text=locked and "Fijar velocidad   •   Sí" or "Fijar velocidad   •   No"
		lock.BackgroundColor3=locked and K.green or K.blue
	end
	local function commit(n)
		n=math.clamp(n,lo,hi)
		if not locked and current~=n then ctx.request("setSetting","runSpeed",n) end
		paint(current)
	end
	for i,d in {-10,-5,-1,1,5,10} do
		buttons[d]=K.button(box,string.format("%+d",d),16+(i-1)*58,148,50,44,K.blue,function() commit(current+d) end)
	end
	local function move(input)
		paint(lo+(hi-lo)*math.clamp((input.Position.X-track.AbsolutePosition.X)/math.max(1,track.AbsoluteSize.X),0,1))
	end
	track.InputBegan:Connect(function(input)
		if locked or drag then return end
		if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
			drag=input
			move(input)
		end
	end)
	Input.InputChanged:Connect(function(input)
		if drag and (drag==input or (drag.UserInputType==Enum.UserInputType.MouseButton1 and input.UserInputType==Enum.UserInputType.MouseMovement)) then move(input) end
	end)
	Input.InputEnded:Connect(function(input)
		if drag and (drag==input or (drag.UserInputType==Enum.UserInputType.MouseButton1 and input.UserInputType==drag.UserInputType)) then
			drag=nil
			if ctx.modals.current==ctx.modals.windows.speed and input.UserInputState~=Enum.UserInputState.Cancel then commit(preview) end
		end
	end)
	function self:reset() drag=nil end
	function self:update(s)
		resize()
		hi=math.max(lo,math.floor(math.min(s.walkSpeed,Config.LOBBY_MAX_WALKSPEED)))
		current=math.clamp(math.floor(s.lobbySpeed),lo,hi)
		locked=s.settings.lockSpeed==1
		if locked then drag=nil end
		paint(drag and preview or current)
	end
	task.spawn(function()
		while bar.Parent do
			local h=player.Character and player.Character:FindFirstChildOfClass("Humanoid")
			actual.Text=string.format("%.1f u/s",h and h.WalkSpeed or current)
			task.wait(.25)
		end
	end)
	return self
end
return Speed

local Tween=game:GetService("TweenService")
local Input=game:GetService("UserInputService")
local GuiService=game:GetService("GuiService")
local Context=game:GetService("ContextActionService")
local K=require(script.Parent.Kit)
local Controller={}
Controller.__index=Controller
function Controller.new(gui,close)
	local self=setmetatable({gui=gui,close=close,windows={},zoom=1},Controller)
	local shade=K.make("TextButton",gui,{Name="FondoModal",Text="",BackgroundColor3=Color3.fromHex("030913"),
		Size=K.fill,BorderSizePixel=0,Visible=false,Selectable=false,AutoButtonColor=false,ZIndex=30})
	self.shade=shade
	shade.Activated:Connect(function(input)
		local w=self.current
		if not w then return end
		local delta=Vector2.new(input.Position.X,input.Position.Y)-w.box.AbsolutePosition
		local size=w.box.AbsoluteSize
		if delta.X<0 or delta.Y<0 or delta.X>size.X or delta.Y>size.Y then close() end
	end)
	gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() self:resize() end)
	GuiService.MenuOpened:Connect(function() if self.current then close() end end)
	Context:BindActionAtPriority("CerrarVentana",function(_,phase)
		if not self.current then return Enum.ContextActionResult.Pass end
		if phase==Enum.UserInputState.Begin then close() end
		return Enum.ContextActionResult.Sink
	end,false,Enum.ContextActionPriority.High.Value,Enum.KeyCode.Escape,Enum.KeyCode.ButtonB)
	return self
end
function Controller:window(id,title,icon,w,h,popover)
	local box=K.frame(self.gui,id,0,0,w,h,K.panel,16,K.brass)
	box.Visible=false
	box.Active=true
	box.ZIndex=31
	box.AnchorPoint=popover and Vector2.new(0,1) or Vector2.new(.5,.5)
	box.Position=popover and UDim2.new(0,16,1,-76) or UDim2.fromScale(.5,.5)
	K.gradient(box,Color3.new(1,1,1),Color3.fromHex("9FB3CC"))
	local scale=K.make("UIScale",box)
	local colors={backpack="0AA9FF",workshop="FA9427",Menu="2084FB",spin="BB50F7",routes="00B4BB",speed="258CFA",robux="F23F95"}
	local header=K.frame(box,"Cabecera",0,0,w,55,Color3.fromHex(colors[id] or "2084FB"),14)
	K.gradient(header,Color3.new(1,1,1),Color3.fromHex("A5BCF8"))
	local art=K.image(box,icon,16,11,36)
	local heading=K.text(box,title,62,9,w-120,38,24,K.white,true)
	heading.Name="Titulo"
	local x=K.button(box,"X",w-49,10,38,36,K.red,self.close)
	x.Name="Cerrar"
	K.frame(box,"LineaCabecera",14,56,w-28,1,K.edge)
	self.windows[id]={box=box,w=w,h=h,scale=scale,popover=popover,close=x,heading=heading,icon=art}
	self:resize()
	return box
end
function Controller:resize()
	local size=self.gui.AbsoluteSize
	for _,w in self.windows do
		w.fit=math.max(.05,math.min((size.X-26)/w.w,(size.Y-(w.popover and 90 or 18))/w.h,1.25*self.zoom))
		w.scale.Scale=w.fit
	end
end
function Controller:hide(immediate)
	local old=self.current
	if not old then return end
	self.current=nil
	GuiService.SelectedObject=nil
	if self.motion then self.motion:Cancel() end
	if self.fade then self.fade:Cancel() end
	local function finish()
		if self.current~=old then old.box.Visible=false end
		if not self.current then self.shade.Visible=false end
	end
	if immediate or script.Parent:GetAttribute("SinEfectos") then finish() return end
	self.motion=Tween:Create(old.scale,TweenInfo.new(.12),{Scale=old.fit*.94})
	self.fade=Tween:Create(self.shade,TweenInfo.new(.12),{BackgroundTransparency=1})
	self.motion.Completed:Once(finish)
	self.motion:Play()
	self.fade:Play()
end
function Controller:show(id)
	self:hide(true)
	if self.motion then self.motion:Cancel() end
	if self.fade then self.fade:Cancel() end
	local w=self.windows[id]
	self.current=w
	self:resize()
	self.shade.Visible=true
	self.shade.BackgroundTransparency=1
	w.box.Visible=true
	w.scale.Scale=w.fit*.9
	self.motion=Tween:Create(w.scale,TweenInfo.new(.18,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=w.fit})
	self.fade=Tween:Create(self.shade,TweenInfo.new(.16),{BackgroundTransparency=w.popover and .75 or .43})
	if script.Parent:GetAttribute("SinEfectos") then
		w.scale.Scale=w.fit
		self.shade.BackgroundTransparency=w.popover and .75 or .43
	else
		self.motion:Play()
		self.fade:Play()
	end
	if Input.GamepadEnabled then
		local button=w.box:FindFirstChild("Girar",true)
		GuiService.SelectedObject=button and button.Selectable and button or w.close
	end
end
return Controller

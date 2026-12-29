local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local K=require(script.Parent.Kit)
local L=require(Shared.PlayerLogic)
local RoutePlan=require(Shared.RoutePlan)
local Progress=require(Shared.TrainingProgress)
local player=game:GetService("Players").LocalPlayer
local Hud={}
local shortcuts={
	{"backpack","Backpack","B"},{"speed","Bolt","V"},{"rewards","Gift","P"},
	{"spin","Wheel","R"},{"robux","Robux","M"},{"settings","Settings","O"},
}
function Hud.new(ctx)
	local gui=ctx.gui
	local self={badges={}}
	local dock=K.frame(gui,"Dock",0,0,62,426)
	dock.AnchorPoint=Vector2.new(1,.5)
	dock.Position=UDim2.new(1,-11,.5,0)
	local railScale=K.make("UIScale",dock)
	local touch=game:GetService("UserInputService").TouchEnabled
	local rail=K.grid(dock,62,62,10)
	for i,spec in shortcuts do
		local id,key,letter=table.unpack(spec)
		local btn=K.icon(dock,key,K.at(0,0),K.at(62,62),true)
		if id=="spin" then
			require(script.Parent.PrizeDial).apply(btn)
			K.text(btn,"▼",18,-4,26,18,18,K.gold).TextStrokeTransparency=.1
		end
		btn.Name=id
		btn.LayoutOrder=i
		btn.BackgroundColor3=Color3.fromHex(({"24B4FF","23D597","FF4776","A45DFF","0FBCCA","FFAD24"})[i])
		btn.BackgroundTransparency=0
		K.trim(btn,15,K.ink)
		btn.UIStroke.Thickness=3
		K.make("UIAspectRatioConstraint",btn,{AspectRatio=1})
		local function glow(on) btn.UIStroke.Color=on and K.gold or K.ink end
		btn.MouseEnter:Connect(function() glow(true) end)
		btn.MouseLeave:Connect(function() glow(false) end)
		btn.Activated:Connect(function() ctx.toggle(id) end)
		local badge=K.frame(btn,"Tecla",41,41,22,22,K.ink,6,K.brass)
		K.text(badge,letter,0,0,22,22,14,K.gold)
		badge.Visible=not touch
		local alert=K.frame(btn,"Aviso",43,-4,22,22,K.red,12,K.gold)
		K.text(alert,"!",0,0,22,22,16)
		self.badges[id]=alert
		alert.Visible=false
	end
	local stats=K.frame(gui,"Estado",12,10,184,169)
	local scale=K.make("UIScale",stats)
	K.make("UIListLayout",stats,{Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder})
	local function stat(key,n,color)
		local f=K.frame(stats,key,0,0,184,38,K.panel,10,K.edge)
		f.LayoutOrder=n
		K.image(f,key,4,2,34)
		return K.text(f,"",45,1,131,36,17,color,true),f
	end
	local coins=stat("Coin",1,K.gold)
	local level,card=stat("Star",2,K.white)
	local xp=K.frame(card,"XP",45,32,128,3,K.ink,2)
	local fill=K.frame(xp,"Progreso",0,0,0,3,K.teal,2)
	local carry,carryBox=stat("PartsCrate",3,K.white)
	carry.Size=K.at(101,36)
	local shortcut=K.frame(carryBox,"Atajo",149,6,27,26,K.ink,7,K.brass)
	local input=game:GetService("UserInputService")
	K.text(shortcut,input.TouchEnabled and "›" or input.GamepadEnabled and "L3" or "G",0,0,27,26,15,K.gold)
	local routes=K.make("TextButton",carryBox,{Name="Rutas",Text="",BackgroundTransparency=1,Size=K.fill})
	routes.Activated:Connect(function() ctx.toggle("routes") end)
	local speed=stat("Bolt",4,K.teal)
	local objective=K.frame(gui,"Objetivo",0,0,488,40,Color3.fromHex("F5FBFF"),11,K.brass)
	objective.Position=UDim2.new(.5,0,0,9)
	objective.AnchorPoint=Vector2.new(.5,0)
	local goalScale=K.make("UIScale",objective)
	local blueprint=K.image(objective,"Blueprint",4,3,34)
	local compass=K.image(objective,"Compass",3,2,36)
	if not compass:GetAttribute("Loaded") then
		compass:Destroy()
		compass=K.text(objective,"▲",3,2,36,36,28,K.teal)
		compass.Name="Compass"
	end
	compass.Visible=false
	local tracking
	function self:track(destination)
		if self.destination==destination then return end
		self.destination=destination
		if tracking then tracking:Disconnect() tracking=nil end
		compass.Visible=false
		blueprint.Visible=true
		if not destination then return end
		tracking=game:GetService("RunService").RenderStepped:Connect(function()
			if not gui.Parent or not destination.Parent then
				self:track(nil)
				return
			end
			if not objective.Visible or not gui.Enabled then return end
			local camera=workspace.CurrentCamera
			local root=player.Character and player.Character:FindFirstChild("HumanoidRootPart")
			local angle=camera and root and RoutePlan.bearing(camera.CFrame.RightVector,destination.WorldPosition-root.Position)
			compass.Visible=angle~=nil
			blueprint.Visible=angle==nil
			if angle then compass.Rotation=angle end
		end)
	end
	local goal=K.text(objective,"",44,1,345,38,16,nil,true)
	local objectiveCoin=K.image(objective,"Coin",394,6,28)
	local reward=K.text(objective,"",425,1,56,38,15,K.gold)
	local function notice(y,color)
		local l=K.text(gui,"",0,0,420,29,15,color)
		l.BackgroundColor3=K.ink
		l.BackgroundTransparency=.12
		l.AnchorPoint=Vector2.new(.5,1)
		l.Position=UDim2.new(.5,0,1,-y)
		l.Size=UDim2.new(.47,0,0,29)
		l.Visible=false
		return K.trim(l,9)
	end
	local session=K.frame(gui,"Entrenamiento",0,0,458,78,K.panel,13,K.brass)
	session.AnchorPoint=Vector2.new(.5,1)
	session.Position=UDim2.new(.5,0,1,-12)
	local size=K.make("UIScale",session)
	K.image(session,"Bolt",10,14,48)
	local target=K.text(session,"",68,6,268,25,17,K.gold,true)
	local rate=K.text(session,"",68,31,268,25,15,K.teal,true)
	local line=K.frame(session,"Meta",68,59,268,6,K.ink,3)
	local bar=K.frame(line,"Avance",0,0,0,6,K.teal,3)
	local stop=K.button(session,"Parar",350,14,96,50,K.red,function()
		ctx.request("stopTraining","")
	end)
	local function visibility()
		session.Visible=player:GetAttribute("Training")==true
		if session.Visible and self.state then self:progress(self.state) end
	end
	function self:progress(s)
		local goal=Progress.nextZone(s)
		if goal then
			target.Text=string.format("Z%d · %s  /  %s",goal.index,goal.name,L.formatBig(goal.target))
			rate.Text="+"..L.formatBig(goal.rate).."/s   ·   "..Progress.duration(goal.seconds)
			bar.Size=UDim2.fromScale(goal.fraction,1)
		else
			target.Text="Todas las zonas abiertas"
			rate.Text="+"..L.formatBig(s.trainPerSecond*s.speedMultiplier).."/s"
			bar.Size=K.fill
		end
	end
	player:GetAttributeChangedSignal("Training"):Connect(visibility)
	visibility()
	local loot=notice(45,K.gold)
	local function resize()
		local v=gui.AbsoluteSize
		local zoom=ctx.modals.zoom
		size.Scale=math.clamp(math.min(zoom,(v.X-(touch and 254 or 60))/458),.48,1.18)
		local compact=touch and v.Y<560
		if compact then
			dock.AnchorPoint=Vector2.new(1,0)
			dock.Position=UDim2.new(1,-9,0,7)
			dock.Size=K.at(136,208)
			rail.FillDirectionMaxCells=2
			railScale.Scale=math.max(.1,math.min(zoom,(v.Y-107)/206,v.X/820))
		else
			dock.AnchorPoint=Vector2.new(1,.5)
			dock.Position=UDim2.new(1,-11,.5,touch and -55 or 0)
			dock.Size=K.at(136,208)
			rail.FillDirectionMaxCells=2
			railScale.Scale=math.max(.1,math.min(1.1*zoom,(v.Y-(touch and 160 or 28))/208,v.X/520))
		end
		scale.Scale=math.max(.1,math.min(zoom,v.X/925,v.Y/480))
		goalScale.Scale=math.max(.1,math.min(zoom,(v.X-2*math.max(184*scale.Scale+23,compact and 136*railScale.Scale+16 or 0))/488))
	end
	gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(resize)
	resize()
	function self:navigate(text,urgent)
		self.navigation,self.urgent=text,urgent
		if self.race then text,urgent=self.race,true end
		objective.Visible=text~=nil or self.defaultGoal~=nil
		goal.Size=K.at(text and 428 or 345,38)
		goal.Text=text or self.defaultGoal or ""
		goal.TextColor3=urgent and K.red or K.ink
		reward.TextColor3=K.blue
		reward.Visible,objectiveCoin.Visible=not text,not text
	end
	function self:update(s,route,pending)
		if self.state and session.Visible and s.highestZone>self.state.highestZone then
			ctx.toast("Zona "..s.highestZone.." desbloqueada","ok")
		end
		self.state=s
		self:progress(s)
		local zoom=({.85,1,1.18})[s.settings.scale] or 1
		if zoom~=ctx.modals.zoom then ctx.modals.zoom=zoom ctx.modals:resize() end
		resize()
		coins.Text=ctx.fmt(s.coins)
		local need=s.levelNeed or 0
		level.Text="Nv. "..s.level.."   "..(need>0 and ctx.fmt(s.levelXp).."/"..ctx.fmt(need).." XP" or "MÁX.")
		fill.Size=UDim2.fromScale(need>0 and math.clamp(s.levelXp/need,0,1) or 1,1)
		carry.Text="Carga   "..s.carriedCount.."/"..s.carryCapacity
		speed.Text=L.formatBig(s.speed)
		loot.Visible=s.carriedCount>0
		loot.Text=((s.carriedCount>=s.carryCapacity or s.freeSpace==0) and "Carga llena · Regresa" or "Botín en riesgo").."  +"..ctx.fmt(math.floor(s.carriedCoins*s.coinMultiplier))
		local t=s.tutorial
		self.defaultGoal=t and (route or t.text).."  "..t.progress.."/"..t.target or nil
		if t then reward.Text="+"..ctx.fmt(t.reward) end
		self:navigate(self.navigation,self.urgent)
		self.badges.rewards.Visible=pending
		self.badges.spin.Visible=s.spin.canFree or s.spin.extra>0
		self.badges.backpack.Visible=next(s.capsules)~=nil
	end
	return self
end
return Hud

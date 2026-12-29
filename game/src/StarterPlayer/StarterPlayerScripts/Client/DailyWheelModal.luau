local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Tween=game:GetService("TweenService")
local Data=require(Shared.GameData)
local Prices=require(script.Parent.MarketPrices)
local Logic=require(Shared.InterfaceLogic)
local K=require(script.Parent.Kit)
local Wheel={}

function Wheel.new(ctx)
	local box=ctx.modals:window("spin","Ruleta diaria","Wheel",790,430)
	require(script.Parent.PrizeDial).apply(box.Wheel)
	local base=K.frame(box,"Reloj",12,65,350,350,K.ink,180,K.brass)
	local disc=K.frame(base,"WheelDisc",6,6,338,338)
	local face=K.make("ImageLabel",disc,{Size=K.fill,BackgroundTransparency=1})
	if not require(script.Parent.PrizeDial).apply(face) then K.image(disc,"WheelDisc",0,0,338) end
	K.image(disc,"Clock",140,140,58)
	local grid=K.frame(box,"Premios",377,78,400,246)
	K.grid(grid,191,54,8)
	local cards,total={},0
	for _,p in Data.SpinPrizes do total+=p.weight end
	for i,p in Data.SpinPrizes do
		local r=p.reward
		local key=r.coins and "Coin" or r.trainSeconds and "Bolt" or nil
		local t=(i-1)*math.pi*2/#Data.SpinPrizes
		local slot=K.frame(disc,"Premio"..i,137+103*math.sin(t),136-103*math.cos(t),64,66)
		disc:GetPropertyChangedSignal("Rotation"):Connect(function()
			slot.Rotation=-disc.Rotation
		end)
		if r.capsule then K.egg(slot,r.capsule,10,0,44) else K.image(slot,key,10,0,44) end
		local short=r.coins and tostring(r.coins) or r.trainSeconds and "1 min" or p.label:gsub("Cápsula de ","")
		K.text(slot,short,0,44,64,21,16,K.white).TextStrokeTransparency=.15
		local card=K.frame(grid,"Premio"..i,0,0,191,54,K.card,9,K.edge)
		card.LayoutOrder=i
		if r.capsule then K.egg(card,r.capsule,7,8,38) else K.image(card,key,7,8,38) end
		K.text(card,r.trainSeconds and "Entreno 1 min" or p.label,51,5,94,44,15,nil,true)
		K.text(card,string.format("%g%%",p.weight*100/total),146,6,40,42,16,K.teal)
		cards[i]=card
	end
	K.text(base,"▼",140,-13,70,55,54,K.gold).TextStrokeTransparency=0

	local count=K.frame(grid,"Extras",0,0,191,54,K.ink,9,K.brass)
	count.LayoutOrder=99
	local extras=K.text(count,"",6,4,179,46,17,K.gold)
	local status=K.text(box,"",377,328,390,32,16,K.gold)
	local self={busy=false}
	local spin=K.button(box,"Girar",377,366,191,46,K.green)
	local buy=K.button(box,"Giro extra",576,366,191,46,K.blue,function()
		ctx.request("buyProduct","extraSpin")
	end)
	local quote=Prices.bind(buy,"extraSpin",false,"Giro extra",K.blue)
	local function refresh()
		if not self.data then return end
		local s=self.data
		local extra=self.state.randomAllowed and s.extra or 0
		local left=math.max(0,self.resetAt-os.time())
		local ready=s.canFree or left==0
		extras.Text=extra<s.extra and "Extras en pausa" or "Giros extra   ×"..extra
		spin.Text=self.busy and "Girando…" or ready and "Girar · Gratis" or extra>0 and "Usar giro" or "Mañana"
		status.Text=self.notice or (ready and "Tu giro gratuito está listo" or string.format("Gratis en %02d:%02d:%02d",left//3600,left//60%60,left%60))
		K.enable(spin,not self.busy and (ready or extra>0))
		quote(self.state,self.busy)
	end
	function self:update(state)
		self.state=state
		if self.data~=state.spin then
			self.data=state.spin
			self.resetAt=os.time()+state.spin.untilTomorrow
		end
		refresh()
	end
	spin.Activated:Connect(function()
		if self.busy or not spin.Active then return end
		self.busy=true
		self.notice="Buena suerte"
		refresh()
		local result=ctx.request("spinWheel","")
		local index=result and result.ok and result.extra
		if cards[index] then
			for _,c in cards do c.UIStroke.Color=K.edge c.BackgroundColor3=K.card end
			ctx.sound("ruleta")
			local target=Logic.stopAngle(disc.Rotation,index)
			local motion=Tween:Create(disc,TweenInfo.new(script.Parent:GetAttribute("SinEfectos") and 0 or 4,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{Rotation=target})
			motion:Play()
			motion.Completed:Wait()
			disc.Rotation=target%360
			cards[index].UIStroke.Color=K.gold
			cards[index].BackgroundColor3=K.green
			self.notice=result.message
			if not box.Visible then ctx.toast(result.message,"ok") end
			task.delay(4,function() if not self.busy then self.notice=nil refresh() end end)
		else
			self.notice=nil
		end
		self.busy=false
		refresh()
	end)
	task.spawn(function()
		while box.Parent do task.wait(1) if box.Visible then refresh() end end
	end)
	return self
end
return Wheel

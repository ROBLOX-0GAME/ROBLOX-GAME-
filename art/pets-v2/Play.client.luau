-- Execute in Client during Studio Play. Uses only local models and ephemeral UI.
local pl=game.Players.LocalPlayer
local c=pl.PlayerScripts.Client
local s=require(c.PetStage)
local motion=require(c.PetMotion)
local mesh=require(c.PetMesh)
local stats=game:GetService("Stats")
local run=game:GetService("RunService")
local samples,frames={},{}
local quiet=c:GetAttribute("SinEfectos")
local peakRate,peakRibbons,peakLiving,peakArea=0,0,0,0
local mobile=motion.mobile()
local marker=Instance.new("Folder")
marker.Name="QA040"
marker.Parent=workspace
local function sample(i)
	task.wait(.1)
	table.insert(samples,{i,math.round(stats:GetTotalMemoryUsageMb()*10)/10,stats.InstanceCount,#marker:GetDescendants(),pl.PlayerGui:FindFirstChild("Eclosión")~=nil})
end
local function perform()
	s.cancel()
	for _,hz in {15,24,30,60,90,144} do
		for _,fast in {true,false} do
			local duration=fast and .35 or .75
			for f=0,math.ceil(hz*duration) do
				local _,_,_,a=motion.opening(f/hz,fast,false)
				assert((a==1)==(f/hz>=duration))
			end
		end
	end
	for _,phone in {true,false} do
		local b=motion.budget(phone)
		for i=1,18 do
			local rate,trails=motion.allocate(b,motion.info("P15"),i<=3,10,true,false,false)
			assert(b.rate>=0 and b.trails>=0 and (not phone or trails<=1))
			if i>7 then assert(rate==0) end
		end
	end
	for i=0,30 do
		local id=({"cat","titan","phoenix"})[i%3+1]
		s.fast=i%2==0
		c:SetAttribute("SinEfectos",i%7==3)
		s.reward({petId=id,eggId=id=="cat" and "brass" or "cosmic"})
		local model=assert(mesh.new(motion.real[id],false))
		local ball=Instance.new("Part")
		ball.Anchored=true
		ball.CanCollide=false
		ball.CanQuery=false
		ball.CanTouch=false
		ball.Transparency=1
		ball.Parent=marker
		local origin=pl.Character:GetPivot()*CFrame.new(3,1,3)
		ball.CFrame=origin
		local rig={visual=model,phase=i,ball=ball,mine=true,distance=10,start=time(),last=ball.Position,joints=motion.bind(model),info=motion.info(id)}
		motion.fx(rig)
		model.Parent=marker
		local gui=pl.PlayerGui:FindFirstChild("Eclosión")
		local layer=gui:FindFirstChild("Scene",true)
		local start=time()
		for j=1,240 do
			local dt=run.PreRender:Wait()
			table.insert(frames,dt*1000)
			ball.CFrame=origin*CFrame.new(0,0,(time()-start)*8+(j>=6 and 18 or 0))
			local rate,n=motion.update(rig,motion.budget(mobile),dt,time(),motion.quiet(),false)
			peakRate=math.max(rate,peakRate)
			peakRibbons=math.max(n,peakRibbons)
			local p=rig.info.profile
			local living=math.ceil(rate*p.vida_s)
			peakLiving=math.max(peakLiving,living)
			local cam=workspace.CurrentCamera
			local h=cam.ViewportSize.Y
			local px=p.tamano_studs*h/(2*math.tan(math.rad(cam.FieldOfView/2))*math.max(1,(cam.CFrame.Position-ball.Position).Magnitude))
			peakArea=math.max(peakArea,living*px*px)
			if j==4 and i%5==1 then layer:SetAttribute("Skip",true) end
			if layer:GetAttribute("Finished") then break end
		end
		assert(layer:GetAttribute("Finished") and layer:GetAttribute("Revealed"),"No terminó "..id)
		s.cancel()
		marker:ClearAllChildren()
		if i%10==0 then sample(i) end
	end
end
local ok,err=pcall(perform)
marker:Destroy()
c:SetAttribute("SinEfectos",quiet)
s.fast=false
s.cancel()
table.sort(frames)
return {ok=ok,error=tostring(err),mobile=mobile,frames=#frames,p50=frames[math.ceil(#frames*.5)],p95=frames[math.ceil(#frames*.95)],samples=samples,rate=peakRate,trails=peakRibbons,estimatedAlive=peakLiving,estimatedPixels=peakArea}

-- Studio gallery and confirmed server rewards. This module has no remotes.
local Run=game:GetService("RunService")
local player=game.Players.LocalPlayer
local K=require(script.Parent.Kit)
local Motion=require(script.Parent.PetMotion)
local Mesh=require(script.Parent.PetMesh)
local ReplicatedStorage=game:GetService("ReplicatedStorage")
local Shared=ReplicatedStorage:WaitForChild("Shared")
local D=require(Shared.GameData)
local C,R,V=CFrame.new,CFrame.Angles,Vector3.new
local Stage={}
Stage.fast=false
local active
local function screen(title,width,height)
	if active then active:Destroy() end
	local ui=K.make("ScreenGui",player.PlayerGui,{Name=title,DisplayOrder=64,ResetOnSpawn=true,ZIndexBehavior=Enum.ZIndexBehavior.Sibling})
	active=ui
	local shade=K.make("TextButton",ui,{Text="",AutoButtonColor=false,Size=K.fill,BackgroundColor3=Color3.fromHex("060C26"),BackgroundTransparency=.19})
	local box=K.frame(shade,title,0,0,width,height,K.ink,23,K.edge)
	box.AnchorPoint=Vector2.new(.5,.5)
	box.Position=UDim2.fromScale(.5,.5)
	local scale=K.make("UIScale",box)
	local function resize()
		local v=shade.AbsoluteSize
		scale.Scale=math.min(1.23,(v.X-12)/width,(v.Y-12)/height)
	end
	resize()
	shade:GetPropertyChangedSignal("AbsoluteSize"):Connect(resize)
	ui.Destroying:Once(function() if active==ui then active=nil end end)
	K.gradient(box,Color3.fromHex("FFFFFF"),Color3.fromHex("ABB9E7"))
	return ui,box
end
local function view(parent,x,y,w,h)
	local v=K.make("ViewportFrame",parent,{Position=K.at(x,y),Size=K.at(w,h),BackgroundTransparency=1,
		LightColor=Color3.fromHex("FFF3D6"),Ambient=Color3.fromHex("CDD4F4"),LightDirection=V(.4,-.9,-.77)})
	v.CurrentCamera=K.make("Camera",v,{FieldOfView=31})
	return v
end
local function fit(v,m,factor)
	local center,size=m:GetBoundingBox()
	local radius=math.max(size.X,size.Y,size.Z)*factor
	v.CurrentCamera.CFrame=CFrame.lookAt(center.Position+V(0,radius*.11,radius*2.23),center.Position)
end
function Stage.portrait(parent,id,fallback)
	local key=Motion.real[id] or Motion.shell[id]
	local function icon()
		if not parent.Parent then return end
		if fallback then K.image(parent,fallback,6,3,54) else K.egg(parent,id,6,3,54) end
	end
	if not key then icon() return end
	task.spawn(function()
		local m=Mesh.new(key,true)
		if not m then icon() return end
		if not parent.Parent then m:Destroy() return end
		local v=view(parent,4,1,58,58)
		m.Parent=v
		m:PivotTo(R(0,-.29,0))
		fit(v,m,.99)
	end)
end
local function load(id,light)
	local art=Motion.real[id] or id
	local obj=Motion.catalog.pets[art] and Mesh.new(art,light)
	if obj then return obj,Motion.bind(obj) end
	local factory=script.Parent:FindFirstChild("MiniaturaMascota")
	if factory and D.Pets[id] then return factory:Invoke(id) end
end
local function decal(parent,key,tint,x,y,size)
	local image=K.make("ImageLabel",parent,{AnchorPoint=Vector2.new(.5,.5),Position=K.at(x,y),Size=K.at(size,size),
		BackgroundTransparency=1,ImageColor3=tint})
	local mask=Motion.mask(key)
	if mask then image.ImageContent=Content.fromObject(mask) else image.Image="rbxasset://textures/particles/sparkles_main.dds" end
	return image
end
local function connection(parent,step)
	local c=Run.PreRender:Connect(step)
	parent.Destroying:Once(function() c:Disconnect() end)
end

-- ViewportFrames do not simulate particle emitters. Draw the same masks on the local stage.
local function populate(stage,items,state,w,h,angle,fast)
	local quiet=Motion.quiet()
	local opening=state=="Abrir"
	local rigs={}
	local strongest=1
	for index,item in items do
		local info=Motion.info(item.id)
		local obj,joints,hinges=load(item.id,script.Parent:GetAttribute("ReducirDetalle")==true)
		if not stage.Parent then if obj then obj:Destroy() end return end
		local cell=w/#items
		local cx=cell*(index-.5)
		local size=math.min(cell,h)
		local halo=decal(stage,info.level>=8 and "eclipse" or info.level>=5 and "esfera" or "halo",info.b,cx,h*.5,size*.91)
		halo.ImageTransparency=info.level>=5 and .33 or .75
		local second=info.level>=6 and decal(stage,info.level==7 and "cuarzo" or "onda",info.a,cx,h*.5,size*.84)
		local v=view(stage,cx-size/2,(h-size)/2,size,size)
		if not obj then
			K.text(stage,info.name,cx-cell/2,h*.4,cell,42,19,K.gold)
			continue
		end
		obj.Parent=v
		fit(v,obj,1.13)
		local petCam=v.CurrentCamera.CFrame
		local egg=opening and not quiet and Mesh.new(item.shell,false)
		if not v.Parent then if egg then egg:Destroy() end return end
		if egg then
			egg.Parent=v
			fit(v,egg,1.06)
			obj.Parent=stage
		end
		local r={hinges=hinges,info=info,joints=joints,visual=obj,phase=index*1.34,egg=egg,shell=egg and Motion.bind(egg),camera=petCam,
			view=v,halo=halo,second=second,stars={},x=cx,size=size,trail={}}
		table.insert(rigs,r)
		if info.level>rigs[strongest].info.level then strongest=#rigs end
	end
	if not stage.Parent then return end
	if #rigs==0 then
		stage:SetAttribute("Revealed",true)
		stage:SetAttribute("Finished",true)
		return
	end
	local highest=rigs[strongest]
	local wave=decal(stage,"onda",highest.info.b,w/2,h/2,1)
	local budget=Motion.mobile() and 12 or 24
	local order=table.clone(rigs)
	table.sort(order,function(a,b) return a.info.level>b.info.level end)
	for i,r in order do
		local p=r.info.profile
		local density=Motion.mobile() and .5 or 1
		local amount=opening and p.rafaga_revelar or state=="Equipar" and p.pulso_equipar or 0
		local count=math.min(amount,math.max(0,budget-(#order-i)*2))
		budget-=count
		local key=r.info.spec and r.info.spec.mascara:match("([^/]+)%.png") or "estrella"
		if not quiet then
			for j=1,count+math.ceil((state=="Carrera" and p.tasa_marcha or p.tasa_reposo)*p.vida_s*density) do
				local star=decal(stage,key,j%2==0 and r.info.a or r.info.b,r.x,h/2,1)
				table.insert(r.stars,{star,j<=count})
			end
			if state=="Carrera" then
				for j=1,math.min(r.info.trails,Motion.mobile() and 1 or 3) do
					local ribbon=K.frame(stage,"Cinta",0,0,r.size*.24,5,j==2 and r.info.a or r.info.b,3)
					ribbon.BackgroundTransparency=.33
					table.insert(r.trail,ribbon)
				end
			end
		end
	end
	local started=time()
	local skipped=false
	local function update()
		local t=time()-started
		local bounce,charge,split,reveal=Motion.opening(t,fast,quiet)
		if not opening then split=1 reveal=state=="Equipar" and math.min(t/.32,1) or 1 end
		if stage:GetAttribute("Skip") then
			skipped=true
			split,reveal=1,1
		end
		wave.Visible=opening and not skipped and not quiet and split>0 and reveal<1
		wave.Size=K.at(w*(.19+.68*split),h*(.11+.26*split))
		wave.ImageTransparency=.18+.82*reveal
		stage:SetAttribute("Revealed",split==1)
		stage:SetAttribute("Finished",reveal==1)
		for _,r in rigs do
			local drive=quiet and 0 or t
			r.halo.Rotation=drive*26
			if r.info.level>=5 then
				local pulse=opening and not quiet and math.sin(reveal*math.pi) or 0
				r.halo.ImageTransparency=.29-.23*pulse
				local span=r.size*(.9+.075*pulse)
				r.halo.Size=K.at(span,span)
			end
			if r.second then
				r.second.Rotation=-drive*47
				r.second.ImageTransparency=.31+.14*math.cos(drive*4)
			end
			if r.egg and split<1 then
				Motion.egg(r.shell,C(),bounce,charge,split)
			else
				if r.egg then
					r.egg:Destroy()
					r.egg=nil
					r.visual.Parent=r.view
					r.view.CurrentCamera.CFrame=r.camera
				end
				r.view.ImageTransparency=quiet and math.max(0,1-t/.12) or 0
				local turn=math.rad(angle.Value)+.18*math.sin(drive*1.84)
				Motion.pose(r,R(0,turn,0),t,state=="Carrera",reveal,0,quiet)
			end
			for j,line in r.trail do
				line.Position=K.at(r.x-r.size*.48,h*.55+j*10+math.sin(t*7+j)*7)
				line.Rotation=9*math.sin(t*6+j)
			end
			for j,pair in r.stars do
				local star,burst=pair[1],pair[2]
				star.Visible=split==1 and (not burst or reveal<1)
				if not star.Visible then continue end
				local u=burst and reveal or (t/r.info.profile.vida_s+j*.381)%1
				local a=j*2.4+u*.55
				local radius=r.size*(burst and (.25+.22*u) or (.35+.085*u))
				if r.info.level==7 then a+=t*1.72 end
				if r.info.level==8 then radius=r.size*(.48-.18*u) end
				local side=r.size*math.clamp(r.info.profile.tamano_studs*.39,.063,.115)*math.min(1,u*5)
				star.Position=K.at(r.x+radius*math.cos(a),h/2+radius*math.sin(a))
				star.Size=K.at(side,side)
				star.ImageTransparency=u*u
				star.Rotation=a*32
			end
		end
	end
	update()
	connection(stage,update)
end
local function show(stage,items,state,angle,fast)
	local layer=stage:FindFirstChild("Scene")
	if layer then layer:Destroy() end
	local size=stage.Size
	local nextLayer=K.frame(stage,"Scene",0,0,size.X.Offset,size.Y.Offset)
	task.spawn(populate,nextLayer,items,state,size.X.Offset,size.Y.Offset,angle,fast)
	return nextLayer
end
function Stage.cancel()
	if active then active:Destroy() end
end
function Stage.reward(extra)
	local egg=D.Eggs[extra.eggId]
	if not egg or not egg.chances[extra.petId] then return end
	local ui,box=screen("Eclosión",532,514)
	local id=extra.petId
	local info=Motion.info(id)
	local accent=Color3.fromHex(info.profile.color)
	K.image(box,"Gift",20,13,40)
	K.text(box,egg.name,68,12,395,40,23,K.gold)
	local angle=K.make("NumberValue",box,{Value=-16})
	local stage=K.frame(box,"Luz",8,48,516,311)
	local title=K.text(box,"Abriendo…",12,360,508,43,31,K.white)
	local sub=K.text(box,"",12,403,508,32,19,accent)
	local click
	click=K.button(box,"Saltar",136,450,260,48,K.blue,function()
		local l=stage:FindFirstChild("Scene")
		if not l or l:GetAttribute("Finished") then ui:Destroy() else l:SetAttribute("Skip",true) end
	end)
	K.button(box,"×",472,12,44,40,K.card,function() ui:Destroy() end)
	local l=show(stage,{{id=id,shell=Motion.shell[extra.eggId]}},"Abrir",angle,Stage.fast)
	local function status()
		if l:GetAttribute("Revealed") then
			title.Text=info.name
			sub.Text=info.rarity..string.format("   ·   +%.0f%% de velocidad",D.Pets[id].bonus*100)
		end
		if l:GetAttribute("Finished") then click.Text="Continuar" end
	end
	l:GetAttributeChangedSignal("Revealed"):Connect(status)
	l:GetAttributeChangedSignal("Finished"):Connect(status)
	status()
end
function Stage.gallery(index,slot)
	if not Run:IsStudio() then return end
	local ui,box=screen("Galería",900,540)
	local list=Motion.catalog.eggs
	local family=index or 1
	local choice=slot or 1
	local angle=K.make("NumberValue",box,{Value=-18})
	local bar=K.frame(box,"Familias",14,61,872,47)
	local cards=K.frame(box,"Opciones",14,123,548,306)
	local stage=K.frame(box,"Vista",568,121,318,284,K.panel,18,K.edge)
	local caption=K.text(box,"",568,404,318,32,16,K.white)
	local title=K.text(box,"",66,10,491,42,25,K.gold,true)
	K.image(box,"Clock",16,9,45)
	K.text(box,"STUDIO   /   SIN PREMIOS",566,14,260,36,15,K.teal)
	K.button(box,"×",839,10,45,41,K.red,function() ui:Destroy() end)
	local function play(mode,batch)
		local h=list[family]
		local id=h.opciones[choice]
		local pet=Motion.catalog.pets[id]
		local items={{id=id,shell=h.id_arte}}
		if batch then
			for j=1,2 do table.insert(items,{id=h.opciones[(choice+j-1)%6+1],shell=h.id_arte}) end
		end
		caption.Text=batch and "Lote de prueba · 3" or pet.nombre.." · "..pet.rareza
		return show(stage,items,mode,angle,Stage.fast)
	end
	local function refresh()
		K.clear(bar)
		K.clear(cards)
		local h=list[family]
		title.Text=h.nombre.."    /    6 mascotas"
		for i,group in list do
			local label=group.nombre:gsub("^Huevo de ",""):gsub("^Huevo ","")
			K.button(bar,label,(i-1)*110,0,103,44,family==i and K.green or K.card,function()
				family,choice=i,1
				refresh()
			end)
		end
		for i,id in h.opciones do
			local info=Motion.info(id)
			local card=K.button(cards,"",((i-1)%3)*184,math.floor((i-1)/3)*155,177,148,choice==i and K.blue or K.card,function()
				choice=i
				for _,child in cards:GetChildren() do child.BackgroundColor3=child.Name==id and K.blue or K.card end
				play("Reposo")
			end)
			card.Name=id
			local v=view(card,28,0,110,97)
			K.text(card,info.name,0,93,165,26,16,K.white)
			K.text(card,info.rarity,0,117,165,24,15,Color3.fromHex(info.profile.color))
			task.spawn(function()
				local m=Mesh.new(id,true)
				if not m then return end
				if not v.Parent then m:Destroy() return end
				m.Parent=v
				m:PivotTo(R(0,-.31,0))
				fit(v,m,1.02)
			end)
		end
		play("Reposo")
	end
	for i,mode in {"Reposo","Carrera","Equipar","Abrir"} do
		K.button(box,mode,14+(i-1)*137,445,130,42,mode=="Abrir" and K.green or K.blue,function() play(mode) end)
	end
	K.button(box,"Girar 90°",568,445,152,42,K.card,function() angle.Value+=90 end)
	K.button(box,"Lote ×3",729,445,157,42,K.card,function() play("Abrir",true) end)
	local fast
	local function speed() return Stage.fast and "Rápida · 0,35 s" or "Normal · 0,75 s" end
	fast=K.button(box,speed(),666,495,220,34,K.green,function() Stage.fast=not Stage.fast fast.Text=speed() end)
	K.text(box,"Elige el resultado para probar su movimiento. La galería no realiza sorteos.",18,495,629,33,15,K.muted,true)
	refresh()
	return ui,play
end
player.CharacterRemoving:Connect(Stage.cancel)
return Stage

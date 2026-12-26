-- ART-029. Decoración local que usa las mallas de Blender de Companions.
local run = game:GetService("RunService")
-- ART-030. La decoración es local y no cambia la física del servidor.
local tags = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local data = require(Shared:WaitForChild("GameData"))
local map = workspace:WaitForChild("Mapa")
local zones = map:WaitForChild("Zonas")
local owners = map:WaitForChild("Duenos")
local meshes = script.Parent:WaitForChild("MallasRelojeras",15)
local V,C,R = Vector3.new,CFrame.new,CFrame.Angles
local hex = Color3.fromHex
local gold,wood,ink,light = hex("F6BE56"),hex("753F37"),hex("192E4D"),hex("FFF3B1")
local function group(parent,name)
	local m=Instance.new("Model")
	m.Name,m.Parent=name,parent
	return m
end
local scene=group(workspace,"DetallesRelojeros")
local rooms=group(scene,"Interiores")
local actors=group(scene,"Relojeros")
local function piece(m,shape,color,size,cf)
	local template=meshes and meshes:FindFirstChild(shape)
	local p=template and template:Clone() or Instance.new("Part")
	p.Anchored=true
	p.CanCollide,p.CanTouch,p.CanQuery,p.CastShadow=false,false,false,false
	p.Material=color==light and Enum.Material.Neon or color==gold and Enum.Material.Metal or Enum.Material.SmoothPlastic
	p.Name,p.Size,p.Color,p.CFrame=shape,size,color,cf
	p.Parent=m
	return p
end

local furniture = game:GetService("HttpService"):JSONDecode([==[{"palette":{"ink":"102443","ocean":"1B4161","brass":"C57838","gold":"F4BA4C","ivory":"FFF1CC","glow":"8DFBFF","accent":"098D8F","dark":"133B5D","glass":"59D8D5","oak":"7A3B28","berry":"E64F53"},"models":{"Comoda":[["soft","oak",0,0,0,3.81,1.94,1.8,0],["soft","ink",0,-0.78,0,4,0.29,1.98,0],["soft","gold",0,0.83,0,4.08,0.22,2.03,0],["soft","dark",0,0.98,0,4.16,0.15,2.08,0],["soft","brass",-1.8,0,-0.92,0.22,1.63,0.19,0],["soft","brass",1.8,0,-0.92,0.22,1.63,0.19,0],["soft","accent",0,-0.33,-0.96,3.26,0.59,0.15,0],["gem","gold",-0.9,-0.33,-1.11,0.27,0.27,0.23,0],["gem","gold",0.9,-0.33,-1.11,0.27,0.27,0.23,0],["soft","accent",0,0.35,-0.96,3.26,0.59,0.15,0],["gem","gold",-0.9,0.35,-1.11,0.27,0.27,0.23,0],["gem","gold",0.9,0.35,-1.11,0.27,0.27,0.23,0]],"Armario":[["soft","oak",0,0,0,3.81,1.94,1.8,0],["soft","ink",0,-0.78,0,4,0.29,1.98,0],["soft","gold",0,0.83,0,4.08,0.22,2.03,0],["soft","dark",0,0.98,0,4.16,0.15,2.08,0],["soft","brass",-1.8,0,-0.92,0.22,1.63,0.19,0],["soft","brass",1.8,0,-0.92,0.22,1.63,0.19,0],["soft","accent",-0.81,0,-1,1.52,1.34,0.18,0],["gem","gold",-0.3,0,-1.17,0.28,0.36,0.24,0],["soft","oak",-1.73,2.12,0,0.28,2.24,1.8,0],["soft","accent",0.81,0,-1,1.52,1.34,0.18,0],["gem","gold",0.3,0,-1.17,0.28,0.36,0.24,0],["soft","oak",1.73,2.12,0,0.28,2.24,1.8,0],["soft","oak",0,2.12,0.84,3.33,2.24,0.19,0],["soft","brass",0,3.28,0,4.06,0.25,2.05,0],["gear","gold",0,3.33,-1,0.77,0.77,0.14,0]],"Relojera":[["soft","oak",0,0,0,3.81,1.94,1.8,0],["soft","ink",0,-0.78,0,4,0.29,1.98,0],["soft","gold",0,0.83,0,4.08,0.22,2.03,0],["soft","dark",0,0.98,0,4.16,0.15,2.08,0],["soft","brass",-1.8,0,-0.92,0.22,1.63,0.19,0],["soft","brass",1.8,0,-0.92,0.22,1.63,0.19,0],["gear","brass",-1.04,0,-0.98,1.05,1.05,0.21,0],["gem","glow",-1.04,0,-1.14,0.34,0.34,0.19,0],["gear","brass",1.04,0,-0.98,1.05,1.05,0.21,0],["gem","glow",1.04,0,-1.14,0.34,0.34,0.19,0],["gear","gold",0,0,-1.14,1.38,1.38,0.21,0],["gem","accent",0,0,-1.32,0.7,0.7,0.27,0]],"Estufa":[["soft","oak",0,0,0,3.81,1.94,1.8,0],["soft","ink",0,-0.78,0,4,0.29,1.98,0],["soft","gold",0,0.83,0,4.08,0.22,2.03,0],["soft","dark",0,0.98,0,4.16,0.15,2.08,0],["soft","brass",-1.8,0,-0.92,0.22,1.63,0.19,0],["soft","brass",1.8,0,-0.92,0.22,1.63,0.19,0],["soft","ink",0,0,-0.99,2.9,1.24,0.18,0],["quill","berry",-1.02,-0.13,-1.12,0.17,0.78,0.1,0],["quill","glow",-0.68,-0.13,-1.12,0.17,0.61,0.1,0],["quill","berry",-0.34,-0.13,-1.12,0.17,0.78,0.1,0],["quill","glow",0.0,-0.13,-1.12,0.17,0.61,0.1,0],["quill","berry",0.34,-0.13,-1.12,0.17,0.78,0.1,0],["quill","glow",0.68,-0.13,-1.12,0.17,0.61,0.1,0],["quill","berry",1.02,-0.13,-1.12,0.17,0.78,0.1,0],["soft","gold",0,0.55,-1.15,2.56,0.11,0.18,0],["soft","ink",1.49,1.67,0.61,0.48,1.76,0.46,0],["soft","brass",1.49,2.52,0.61,0.63,0.23,0.6,0]]}}]==])
local function decorate(h,floor,door)
	local room=group(rooms,h.Parent.Name.."_"..h.Name)
	local pos=floor.Position*V(1,0,1)
	local cf=CFrame.lookAt(pos,door.Position*V(1,0,1))
	local accent=h.Techo.Color:Lerp(hex("16ABAA"),.27)
	local function add(shape,color,x,y,z,w,b,d,a)
		return piece(room,shape,color,V(w,b,d),cf*C(x,y,z)*R(0,0,math.rad(a or 0)))
	end
	for _,side in {-1,1} do
		local x=side*7.3
		add("soft",wood,x,6.5,11.67,5.55,6.45,.55)
		add("soft",ink,x,6.5,11.34,5.05,5.97,.16)
		for j=0,3 do
			add("soft",gold,x,3.6+j*1.92,11.12,5.4,.13,.91)
		end
		for i=1,6 do
			local height=.8+(i*7%5)*.19
			local dx=x-2.25+i*.59
			add("soft",({accent,wood,hex("D46148"),hex("4689A5")})[1+i%4],dx,5.59+height/2,11,.54,height,.58)
			add("box",gold,dx,5.88,10.7,.51,.09,.04)
		end
		for i=-1,1 do
			add("gear",i==0 and gold or accent,x+i*1.43,8.38,11,1.51,1.51,.18)
			add("gem",light,x+i*1.43,8.38,10.85,.32,.32,.22)
		end
		add("soft",accent,x,4.51,11,3.8,1.49,.8)
		add("gem",gold,x,4.51,10.53,.86,.86,.17)
		add("soft",wood,side*11,5.6,0,.49,8.85,1.19)
		add("soft",gold,side*10.55,6.1,0,.74,2.6,.88)
		add("gem",light,side*10.23,6.1,0,.68,1.95,.68)
		-- Jardineras en los extremos de la fachada, fuera del paso.
		add("soft",wood,x,.77,-15.3,4.3,1.35,2.05)
		add("soft",gold,x,1.29,-15.3,4.54,.22,2.14)
		for i=-2,2 do
			add("gem",i%2==0 and hex("13766B") or hex("4EBA7A"),x+i*.72,1.9,-15.3,1.17,2.4-math.abs(i)*.32,1.5,-i*22)
			if i%2==0 then
				add("gear",accent,x+i*.81,2.45,-15.96,.94,.94,.22)
				add("gem",gold,x+i*.81,2.45,-16.11,.44,.44,.27)
			end
		end
	end
	for _,base in h:GetChildren() do
		local kind=base:GetAttribute("Tipo")
		local rows=kind and furniture.models[kind]
		if not rows then continue end
		for _,row in rows do
			local shape,tone,x,y,z,w,b,d,a=table.unpack(row)
			local color=tone=="accent" and accent or hex(furniture.palette[tone])
			local obj=piece(room,shape,color,V(w,b,d),base.CFrame*C(x,y,z)*R(0,0,math.rad(a)))
			if tone=="glow" then obj.Material=Enum.Material.Neon end
		end
	end
	return room
end

local rigs={}
local function dress(npc,root)
	local m=group(actors,npc.Name)
	local torso=npc.Torso
	local coat=torso.Color:Lerp(ink,.32)
	local skin=npc.Head.Color
	local limbs={}
	local function add(shape,color,x,y,z,w,h,d,a)
		return piece(m,shape,color,V(w,h,d),C(x,y,z)*R(0,0,a or 0))
	end
	add("soft",coat,0,0,0,2.23,2.35,1.39)
	add("soft",wood,0,-.35,-.68,1.57,1.6,.18)
	add("soft",ink,0,-.74,0,2.31,.36,1.58)
	add("gear",gold,0,-.65,-.9,.81,.81,.19)
	add("gem",light,0,-.65,-1.01,.29,.29,.13)
	add("soft",skin,0,1.94,0,2.38,1.98,1.88)
	add("soft",ink,0,2.97,0,2.64,.86,2.04)
	add("soft",coat,0,2.83,-.36,2.76,.23,2.28)
	add("gear",gold,0,3.12,-1.05,.6,.6,.16)
	add("soft",gold,0,2,-1,.69,.11,.18)
	for _,s in {-1,1} do
		add("soft",ink,s*1.12,2.13,0,.35,1.37,1.56)
		add("gear",gold,s*.54,2,-1,.96,.96,.16)
		add("soft",ink,s*.54,2,-1.1,.69,.65,.14)
		add("gem",light,s*.51,2.02,-1.2,.23,.3,.13)
		add("soft",ink,s*.56,2.46,-1.12,.85,.19,.17,s*.28)
		add("soft",wood,s*.43,1.43,-1.01,1.08,.37,.42,-s*.29)
		for _,leg in {true,false} do
			local limb=group(m,leg and "Bota" or "Manga")
			local joint=C(s*(leg and .57 or 1.48),leg and -.99 or .85,0)
			piece(limb,"soft",leg and ink or coat,V(.89,1.91,.99),joint*C(0,-.87,0))
			piece(limb,"soft",gold,V(.96,.25,1.03),joint*C(0,-1.48,0))
			piece(limb,"soft",leg and wood or skin,V(1,.77,leg and 1.46 or 1),joint*C(0,-1.96,-.19))
			limb.WorldPivot=joint
			table.insert(limbs,{limb,joint,leg and s or -s})
		end
	end
	m.WorldPivot=C()
	m:PivotTo(root.CFrame)
	local hidden={}
	for _,p in npc:GetChildren() do
		if p:IsA("BasePart") and p~=root then
			hidden[p]=p.LocalTransparencyModifier
			p.LocalTransparencyModifier=1
		end
	end
	rigs[npc]={model=m,root=root,hidden=hidden,limbs=limbs,last=root.Position,phase=0}
end
run.PreRender:Connect(function(dt)
	for npc,r in rigs do
		if npc.Parent~=owners or r.root.Parent~=npc then
			for p,v in r.hidden do if p.Parent then p.LocalTransparencyModifier=v end end
			r.model:Destroy()
			rigs[npc]=nil
		else
			local pos=r.root.Position
			local dist=((pos-r.last)*V(1,0,1)).Magnitude
			r.last=pos
			r.phase+=dist*.92
			local stride=math.sin(r.phase)*math.min(1,dist/math.max(.001,dt*9))
			local pivot=r.root.CFrame*C(0,-.54+.16*math.abs(stride),0)
			r.model:PivotTo(pivot)
			for _,limb in r.limbs do limb[1]:PivotTo(pivot*limb[2]*R(stride*.71*limb[3],0,0)) end
		end
	end
end)

local loaded,sparks={},{}
local function refresh(camera)
	for h,model in loaded do
		local floor=h:FindFirstChild("Piso")
		if not h:IsDescendantOf(zones) or not floor or (floor.Position-camera).Magnitude>(script.Parent:GetAttribute("ReducirDetalle") and 55 or 96) then
			model:Destroy()
			loaded[h]=nil
		end
	end
	for _,zone in zones:GetChildren() do
		for _,h in zone:GetChildren() do
			if loaded[h] or not h.Name:match("^Casa%d+$") then continue end
			local floor,door=h:FindFirstChild("Piso"),h:FindFirstChild("Puerta")
			if floor and door and h:FindFirstChild("Techo") and (floor.Position-camera).Magnitude<(script.Parent:GetAttribute("ReducirDetalle") and 39 or 76) then
				loaded[h]=decorate(h,floor,door)
			end
		end
	end
	for _,npc in owners:GetChildren() do
		local root=npc:FindFirstChild("HumanoidRootPart")
		if not rigs[npc] and root and npc:FindFirstChild("Pierna") and npc:FindFirstChild("Torso") and npc:FindFirstChild("Head") then
			dress(npc,root)
		end
	end
	local count=0
	local quiet=script.Parent:GetAttribute("SinEfectos") or script.Parent:GetAttribute("ReducirDetalle")
	for item,fx in sparks do
		if quiet or not item:IsDescendantOf(workspace) or not tags:HasTag(item,"PiezaRobable") or (item.Position-camera).Magnitude>48 then
			fx:Destroy()
			sparks[item]=nil
		else count+=1 end
	end
	if quiet or count>=10 then return end
	for _,item in tags:GetTagged("PiezaRobable") do
		if sparks[item] or not item:IsA("BasePart") or not item:IsDescendantOf(workspace) or (item.Position-camera).Magnitude>40 then continue end
		local rarity=item:GetAttribute("Rarity")
		local rank=data.RarityIndex[rarity] or 1
		local fx=Instance.new("ParticleEmitter")
		fx.Name="PolvoEstelar"
		fx.Texture="rbxasset://textures/particles/sparkles_main.dds"
		fx.Color=ColorSequence.new(light,data.RarityColors[rarity] or gold)
		fx.LightEmission=.85
		fx.Rate=math.min(12,2+rank)
		fx.Lifetime=NumberRange.new(.52,1.16)
		fx.Speed=NumberRange.new(.65,1.73)
		fx.SpreadAngle=Vector2.new(32,32)
		fx.Size=NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(.35,.22+.032*rank),NumberSequenceKeypoint.new(1,0)})
		fx.Parent=item
		sparks[item]=fx
		count+=1
		if count>=10 then break end
	end
end
while scene.Parent do
	if workspace.CurrentCamera then refresh(workspace.CurrentCamera.CFrame.Position) end
	task.wait(.3)
end

-- ART-029. Las piezas se regeneran con rewards.py. El servidor ya entregó el premio.
local run = game:GetService("RunService")
-- ART-030. La decoración es local y no cambia la física del servidor.
local gui = game.Players.LocalPlayer:WaitForChild("PlayerGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local shared = ReplicatedStorage:WaitForChild("Shared")
local data = require(shared:WaitForChild("GameData"))
local logic = require(shared:WaitForChild("PlayerLogic"))
local assets = require(shared:WaitForChild("AssetLibrary"))
local catalog = game:GetService("HttpService"):JSONDecode([==[{"palette":{"ink":"102443","ocean":"1B4161","brass":"C57838","gold":"F4BA4C","ivory":"FFF1CC","glow":"8DFBFF","accent":"098D8F","dark":"133B5D","glass":"59D8D5","oak":"7A3B28","berry":"E64F53"},"models":{"base":[["coin","brass",0,0,0,3.23,3.23,0.46,0],["coin","ink",0,0,-0.25,3.04,3.04,0.15,0],["ring","gold",0,0,-0.36,3.04,3.04,0.09,0],["coin","dark",0,0,-0.42,2.76,2.76,0.08,0],["soft","ivory",0.0,1.24,-0.51,0.058,0.2,0.055,0],["soft","ivory",0.62,1.074,-0.51,0.058,0.2,0.055,-30],["soft","ivory",1.074,0.62,-0.51,0.058,0.2,0.055,-60],["soft","ivory",1.24,0.0,-0.51,0.058,0.2,0.055,-90],["soft","ivory",1.074,-0.62,-0.51,0.058,0.2,0.055,-120],["soft","ivory",0.62,-1.074,-0.51,0.058,0.2,0.055,-150],["soft","ivory",0.0,-1.24,-0.51,0.058,0.2,0.055,-180],["soft","ivory",-0.62,-1.074,-0.51,0.058,0.2,0.055,-210],["soft","ivory",-1.074,-0.62,-0.51,0.058,0.2,0.055,-240],["soft","ivory",-1.24,-0.0,-0.51,0.058,0.2,0.055,-270],["soft","ivory",-1.074,0.62,-0.51,0.058,0.2,0.055,-300],["soft","ivory",-0.62,1.074,-0.51,0.058,0.2,0.055,-330],["soft","gold",-0.33,0.29,-0.63,0.1,0.98,0.09,48],["soft","gold",0.33,0.29,-0.63,0.1,0.98,0.09,-48],["gem","glow",0,0,-0.72,0.31,0.31,0.16,0]],"gear":[["gear","gold",0,0,0,1,1,0.12,0],["soft","brass",0,0,0,0.072,0.75,0.074,0],["soft","brass",0,0,0,0.072,0.75,0.074,60],["soft","brass",0,0,0,0.072,0.75,0.074,120],["coin","ink",0,0,-0.06,0.3,0.3,0.14,0],["gem","glow",0,0,-0.16,0.2,0.2,0.11,0]],"rotor":[["ring","gold",0,0,0,2,2,0.08,0],["coin","ink",0,0,-0.06,1.81,1.81,0.08,0],["soft","accent",-0.637,-0.264,-0.16,0.29,0.33,0.095,-67.5],["soft","accent",-0.488,-0.488,-0.16,0.29,0.33,0.095,-45.0],["soft","accent",-0.264,-0.637,-0.16,0.29,0.33,0.095,-22.5],["soft","accent",0.0,-0.69,-0.16,0.29,0.33,0.095,0.0],["soft","accent",0.264,-0.637,-0.16,0.29,0.33,0.095,22.5],["soft","accent",0.488,-0.488,-0.16,0.29,0.33,0.095,45.0],["soft","accent",0.637,-0.264,-0.16,0.29,0.33,0.095,67.5],["quill","gold",0,0,-0.2,0.22,1.66,0.07,0],["coin","brass",0,0,-0.26,0.42,0.42,0.15,0],["gem","glow",0,0,-0.36,0.34,0.34,0.14,0]],"bottom":[["r","accent",0,-0.65,0,2.2,1.26,1.89,0],["soft","gold",0,-0.12,0,2.27,0.16,1.98,0],["soft","ink",0,-0.245,0,2.23,0.11,1.95,0],["quill","gold",-0.52,-0.64,-0.954,0.87,0.105,0.068,36],["quill","gold",0.52,-0.64,-0.954,0.87,0.105,0.068,-36]],"top":[["r","accent",0,0.65,0,2.2,1.26,1.89,0],["soft","gold",0,0.12,0,2.27,0.16,1.98,0],["soft","ink",0,0.245,0,2.23,0.11,1.95,0],["quill","gold",-0.52,0.64,-0.954,0.87,0.105,0.068,-36],["quill","gold",0.52,0.64,-0.954,0.87,0.105,0.068,36],["ring","gold",0,1.39,0,0.59,0.59,0.21,0]],"lock":[["gear","gold",0,0,-1.04,1.04,1.04,0.16,0],["coin","ink",0,0,-1.16,0.72,0.72,0.12,0],["gem","glow",0,0,-1.27,0.41,0.55,0.26,0]]}}]==])
local V,C,R = Vector3.new,CFrame.new,CFrame.Angles
local palette,prototypes = {},{}
for k,v in catalog.palette do palette[k]=Color3.fromHex(v) end
local tones={brass="C87B38",silver="92B2DD",gold="FFB328",cosmic="823ED3"}
local function new(kind,parent,props)
	local o=Instance.new(kind)
	for k,v in props do o[k]=v end
	o.Parent=parent
	return o
end

local function part(parent,kind,tone,size,frame,color)
	local template = prototypes[kind]
	local p = template and template:Clone() or Instance.new("Part")
	if not template then
		if kind == "coin" or kind == "gear" or kind == "ring" then
			p.Shape = Enum.PartType.Cylinder
			size = V(size.Z,size.Y,size.X)
			frame *= R(0,math.pi/2,0)
		elseif kind == "orb" then
			local mesh = Instance.new("SpecialMesh")
			mesh.MeshType = Enum.MeshType.Sphere
			mesh.Parent = p
		end
	end
	p.Anchored = true
	p.CanCollide,p.CanQuery,p.CanTouch,p.CastShadow = false,false,false,false
	p.Name = kind
	p.Size,p.CFrame = size,frame
	p.Color = tone=="accent" and color or palette[tone]
	p.Material = tone=="glow" and Enum.Material.Neon or
		(tone=="brass" or tone=="gold") and Enum.Material.Metal or Enum.Material.SmoothPlastic
	p.Parent = parent
	return p
end

local function draw(parent,key,frame,tint,scale)
	scale = scale or 1
	for _,row in catalog.models[key] do
		local kind,tone,x,y,z,w,h,d,a = table.unpack(row)
		part(parent,kind,tone,V(w,h,d)*scale,frame*C(x*scale,y*scale,z*scale)*R(0,0,math.rad(a)),tint)
	end
end


local function rig(view,key,color)
	local group=Instance.new("Model")
	group.Name=key
	draw(group,key,CFrame.identity,color)
	group.WorldPivot=CFrame.identity
	group.Parent=view
	return group
end

local Assembly=require(script.Parent.AssemblyFx)
local function watchModel(id,view,color)
	if not script.Parent:GetAttribute("ReducirDetalle") then
		local model,animate=Assembly.build(id)
		if model then return model,animate end
	end
	local item=assets.find(assets.WATCH_ASSETS[id])
	if not item or not item:IsA("Model") then return rig(view,"base",color) end
	local m=item:Clone()
	for _,p in m:GetDescendants() do
		if p:IsA("BasePart") then p.Anchored=true p.CanCollide=false
		elseif p:IsA("LuaSourceContainer") then p:Destroy() end
	end
	local cf,sz=m:GetBoundingBox()
	m.WorldPivot=cf
	m:ScaleTo(m:GetScale()*3.5/math.max(sz.X,sz.Y,sz.Z))
	m.Parent=view
	return m
end

local current
local function present(action,extra)
	if script.Parent:GetAttribute("SinEfectos") then return end
	local egg=action=="hatchEgg" or action=="openCapsule"
	local pet=egg and data.Pets[extra.petId]
	local info=action=="craft" and extra.watchKey and logic.watchInfo(extra.watchKey)
	if not pet and not info then return end
	local rarity=pet and pet.rarity or info.rarityName
	local level=data.RarityIndex[rarity] or 1
	local tint=(data.RarityColors[rarity] or palette.gold):Lerp(palette.ivory,.19)
	local hue=Color3.fromHex(tones[extra.eggId] or "EDBC58")
	local modelName=pet and pet.name or info.watch.name
	local library=script.Parent:FindFirstChild("MallasRelojeras")
	if library then for _,m in library:GetChildren() do prototypes[m.Name]=m end end
	local factory=script.Parent:FindFirstChild("MiniaturaMascota")
	if pet and not factory then return end
	if current then current:Destroy() end
	local screen=new("ScreenGui",gui,{Name="Recompensa",DisplayOrder=44,ResetOnSpawn=false,
		ZIndexBehavior=Enum.ZIndexBehavior.Sibling})
	current=screen
	local ok,err=pcall(function()
		local skip=new("TextButton",screen,{Size=UDim2.fromScale(1,1),Text="",AutoButtonColor=false,
			BackgroundColor3=Color3.fromRGB(5,12,31),BackgroundTransparency=.1,BorderSizePixel=0})
		skip.Activated:Connect(function() screen:Destroy() end)
		local stage=new("Frame",skip,{Size=UDim2.fromScale(.96,.98),Position=UDim2.fromScale(.5,.5),
			AnchorPoint=Vector2.new(.5,.5),BackgroundTransparency=1})
		new("UISizeConstraint",stage,{MaxSize=Vector2.new(685,660)})
		local function label(y,h,txt,color,max)
			local l=new("TextLabel",stage,{Position=UDim2.fromScale(.03,y),Size=UDim2.fromScale(.94,h),
				Font=Enum.Font.GothamBold,TextScaled=true,Text=txt,TextColor3=color,BackgroundTransparency=1,ZIndex=4})
			new("UITextSizeConstraint",l,{MaxTextSize=max})
			return l
		end
		local headline=label(.025,.09,pet and "ABRIENDO CÁPSULA" or "ENSAMBLANDO",palette.gold,26)
		local name=label(.745,.112,"",palette.ivory,38)
		local caption=label(.86,.063,"",tint,20)
		label(.945,.045,"Toca para continuar",Color3.fromRGB(179,200,221),15)
		local view=new("ViewportFrame",stage,{Size=UDim2.fromScale(1,.655),Position=UDim2.fromScale(.5,.43),
			AnchorPoint=Vector2.new(.5,.5),BackgroundTransparency=1,Ambient=Color3.fromRGB(162,169,206),
			LightColor=palette.ivory,LightDirection=V(.5,-.8,.55),ZIndex=2})
		new("UIAspectRatioConstraint",view,{AspectRatio=1})
		local camera=new("Camera",view,{FieldOfView=36,CFrame=CFrame.lookAt(V(0,.35,-8.4),V(0,.15,0))})
		view.CurrentCamera=camera
		local dial=rig(view,"gear",tint)
		dial:ScaleTo(4.35)
		local first,second,lock
		if pet then
			first,second,lock=rig(view,"top",hue),rig(view,"bottom",hue),rig(view,"lock",hue)
		else
			first,second,lock=rig(view,"gear",tint),rig(view,"gear",tint),rig(view,"rotor",tint)
		end
		local reward,assemble
		if pet then reward=factory:Invoke(extra.petId) else reward,assemble=watchModel(info.id,view,tint) end
		reward.Parent=screen
		local stars={}
		for j=1,12+math.min(level,10) do
			stars[j]=new("Frame",stage,{AnchorPoint=Vector2.new(.5,.5),Rotation=45,
				BackgroundColor3=j%3==0 and palette.ivory or tint,BorderSizePixel=0,Visible=false,ZIndex=3})
		end
		local start=time()
		local shown=false
		while screen.Parent do
			local t=time()-start
			if t>2.85 then break end
			dial:PivotTo(C(0,.15,1.2)*R(0,0,t*.26))
			if t<.93 then
				local split=math.clamp((t-.6)/.33,0,1)^2
				if pet then
					local rock=R(0,.43*math.cos(4*t),.11*math.sin(t*26))
					first:PivotTo(C(0,split*3.8,0)*rock)
					second:PivotTo(C(0,-split*3.8,0)*rock)
					lock:PivotTo(C(0,0,-split*4)*rock*R(0,0,t*5))
				else
					first:PivotTo(C(-1+split,.66,0)*R(0,0,t*4))
					second:PivotTo(C(1-split,.66,0)*R(0,0,-t*4))
					lock:PivotTo(C(0,-.55+split,0)*R(0,0,t*3))
				end
			else
				if not shown then
					shown=true
					first:Destroy() second:Destroy() lock:Destroy()
					reward.Parent=view
					for _,face in dial:GetChildren() do
						if face:IsA("BasePart") then
							face.Color=tint:Lerp(palette.ink,.74)
							face.Transparency=.28
						end
					end
					headline.Text=pet and "NUEVA MASCOTA" or (info.perfect and "RELOJ PERFECTO" or "RELOJ ARMADO")
					headline.TextColor3=tint
					name.Text=modelName
					caption.Text=pet and rarity or (rarity.."   ·   +"..(extra.xp or info.xp).." XP")
				end
				local age=t-.93
				local pop=math.min(1,age/.39)
				local pivot=C(0,.1+math.sin(age*3)*.07,3*(1-pop)^3)*R(0,.38*math.sin(age*2.7)+3*(1-pop)^3,0)
				if assemble then
					assemble(age,pivot)
					if age>=.66 then assemble=nil reward.WorldPivot=pivot end
				else reward:PivotTo(pivot) end
				for i,star in stars do
					local u=math.min(1,age/(.55+(i%5)*.12))
					local a=2*math.pi*i/#stars
					local r=.08+.27*(1-(1-u)^3)
					local size=(1-u)*(5+i%6)
					star.Visible=u<1
					star.Size=UDim2.fromOffset(size,size)
					star.Position=UDim2.fromScale(.5+r*math.cos(a),.43+r*.78*math.sin(a)+u*u*.065)
				end
			end
			run.RenderStepped:Wait()
		end
	end)
	screen:Destroy()
	if current==screen then current=nil end
	if not ok then warn("Presentación de premio",err) end
end
local event=Instance.new("BindableEvent")
event.Name="PresentarPremio"
event.Event:Connect(present)
event.Parent=script.Parent

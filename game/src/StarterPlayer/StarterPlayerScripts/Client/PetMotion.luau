local C,R,V=CFrame.new,CFrame.Angles,Vector3.new
local sin,cos,pi=math.sin,math.cos,math.pi
local Catalog=require(script.Parent.PetCatalog)
local Mesh=require(script.Parent.PetMesh)
local ReplicatedStorage=game:GetService("ReplicatedStorage")
local Shared=ReplicatedStorage:WaitForChild("Shared")
local D=require(Shared.GameData)
local Motion={}
Motion.catalog=Catalog
Motion.real={cat="P01",phoenix="P11",titan="P13"}
local Gui=game:GetService("GuiService")
local Input=game:GetService("UserInputService")
function Motion.mobile() return Input.TouchEnabled end
function Motion.quiet() return Gui.ReducedMotionEnabled or script.Parent:GetAttribute("SinEfectos")==true end

-- The actual capsule retains its own ID and odds. These four are enamel styles only.
Motion.shell={brass="H01",silver="H07",gold="H05",cosmic="H08"}
function Motion.info(id)
	local real=D.Pets[id]
	local spec=Catalog.pets[Motion.real[id] or id]
	local level=real and math.min(D.RarityIndex[real.rarity],8) or spec.nivel
	local profile=Catalog.levels[level]
	local colors=spec and spec.paleta or {profile.color,"#FFF1B1"}
	return {spec=spec,level=level,profile=profile,a=Color3.fromHex(colors[1]),b=Color3.fromHex(colors[2]),
		name=real and real.name or spec.nombre,rarity=real and real.rarity or spec.rareza,
		trails=math.min(profile.estelas_max,spec and spec.estelas or 3)}
end

function Motion.bind(model)
	local pose={}
	for _,part in model:GetChildren() do
		if part:IsA("BasePart") then
			local pivot=C(part:GetAttribute("Pivot") or Vector3.zero)
			local name=part.Name
			table.insert(pose,{part=part,at=pivot,offset=pivot:Inverse()*part.CFrame,
				kind=name:match("^%a+") or name,side=name:find("-") and -1 or 1,index=tonumber(name:match("%d+$")) or 0})
		end
	end
	return pose
end

function Motion.pose(rig,frame,time,moving,enter,bank,quiet)
	local spec=rig.info.spec
	local anim=spec and spec.animacion
	local phase=quiet and 0 or (time*2*pi/(anim and anim.ciclo_s or 2)+rig.phase)
	local wave=sin(phase)
	local step=sin(phase*(moving and 4 or 1))
	local id=spec and spec.id_arte
	local amp=anim and anim.movimiento_max_studs or .08
	local hit=quiet and 0 or sin(enter*pi)
	local lift=wave*amp*.55+hit*.14
	if id=="P11" or id=="P36" then lift+=hit*.21
	elseif id=="P12" then lift+=.14*sin(enter*2*pi)*(quiet and 0 or 1)
	elseif id=="P07" or id=="P32" then lift+=hit*.15 end
	if moving and not quiet then lift+=math.abs(step)*amp*.44 end
	local rock=quiet and 0 or bank+.046*wave
	local pose=frame*C(0,lift,0)*R((moving and not quiet and -.1 or 0)+hit*.19,0,rock)
	if not rig.joints then
		-- El catálogo anterior mira al eje -Z.
		pose*=R(0,pi,0)
		rig.visual:PivotTo(pose)
		for _,h in rig.hinges or {} do
			local x=C()
			if not quiet then
				if h.wing then x=R(0,h.side*.12*cos(phase*2),h.side*.21*sin(phase*2))
				elseif h.key then x=R(0,time*1.6,0)
				elseif h.halo then x=C(0,.07*wave,0)
				else x=R(0,0,phase*.33) end
			end
			h.part.CFrame=pose*h.pivot*x*h.rel
		end
		return
	end
	for _,j in rig.joints do
		local side,k=j.side,j.kind
		local swing=side*step
		local x=C()
		if not quiet then
			if k=="Pata" or k=="Talon" then
				local stride=(k=="Pata" and 1 or -1)*swing
				x=C(0,math.max(0,stride)*(moving and .077 or .021),0)*R(stride*(moving and .62 or .13)+hit*side*.58,0,0)
				if id=="P45" and k=="Pata" then x=C(0,hit*.72,hit*.49)
				elseif id=="P30" or id=="P32" then x*=C(0,hit*.18,hit*.16)
				elseif id=="P39" and not moving and side>0 then x*=C(0,.056*wave,.127*wave) end
			elseif k=="Ala" or k=="Aleta" then
				x=R(0,side*.21*cos(phase*2),side*(step*(moving and .51 or .16)+.63*hit))
			elseif k=="Pinza" then x=C(-side*.24*hit,.08*swing,0)*R(0,side*hit*.33,.29*step)
			elseif k=="Cuerno" then x=R(.14*wave,0,side*(.13*step+.21*hit))
			elseif k=="Dorsal" then x=R(0,0,.19*math.floor(step*4)/4)
			elseif k=="Antena" then x=R(.12*step,0,side*(.21*sin(phase+side)+.34*hit))
			elseif k=="Branquia" then x=R(0,.23*swing,side*(.18*step+.36*hit))
			elseif k=="Oreja" then x=R(.12*step,0,side*(math.max(0,sin(phase+side))^5*.39+hit*.25))
			elseif k=="Guante" then x=C(-hit*side*.45,swing*.135,moving and .19+.12*step or .09*hit)*R(0,0,swing*.27)
			elseif k=="Engranaje" or k=="Concha" or k=="Llave" or k=="Flor" then
				x=R(0,0,(moving and phase*2 or k=="Llave" and (wave+.3*sin(phase*2))*.4 or phase*.5)+hit*.52)
			elseif k=="Cola" or k=="Espiral" or k=="Plumas" or k=="Aguijon" then
				x=R(.18*wave,.32*step,.226*sin(phase*2+j.index*pi)+hit*(j.index==0 and .28 or -.28))
				if id=="P17" then x*=R(.51*hit,0,0)
				elseif id=="P19" then x*=R(0,(j.index==0 and 1 or -1)*.48*hit,0)
				elseif id=="P16" then x*=R(0,-phase*.5,0)
				elseif id=="P47" then x*=R(.58*hit,0,0) end
			elseif k=="Resorte" then x=C(0,-wave*.067,0)
				local size=j.original or j.part.Size
				j.original=size
				j.part.Size=V(size.X,size.Y*(.84+.16*step),size.Z)
			elseif k=="Brazo" then x=R(.19*wave,0,.28*sin(phase*2+j.index*.81)+.13*(j.index-3)*hit)
			elseif k=="Abanico" then x=C(0,.044*step+hit*.13,0)*R(.14*wave,0,.175*step)
			elseif k=="Cima" then
				if id=="P21" then x=R(0,0,.23*wave+.31*hit)
				else x=C(0,.079*wave+hit*(id=="P42" and .45 or .21),0)*R(0,phase,0) end
			elseif k=="Trio" then x=R(0,.37*sin(phase+side*2),side*.15*wave)
			elseif k=="Pendulo" then x=R(0,0,.54*step)
			elseif k=="Cara" or k=="Casco" then
				local tilt=id=="P18" and .16*math.max(0,wave)^4 or id=="P31" and -.28*hit or .036*step
				x=R(tilt,(id=="P34" or id=="P10" or k=="Casco") and .18*wave or 0,0)
				if id=="P26" then x*=C(0,.096*hit,.177*hit) end
			else x=R(.15*step,0,side*(.22*step+.33*hit)) end
		end
		if quiet and j.original then j.part.Size=j.original end
		j.part.CFrame=pose*j.at*x*j.offset
	end
end

function Motion.opening(elapsed,fast,reduced)
	if reduced then return 0,1,1,math.clamp(elapsed/.12,0,1) end
	local frames=fast and Catalog.opening.rapida_fotogramas_60fps or Catalog.opening.normal_fotogramas_60fps
	local function phase(n) return math.clamp((elapsed*60-frames[n])/(frames[n+1]-frames[n]),0,1) end
	return phase(1),phase(2),phase(3),phase(4)
end
function Motion.egg(joints,frame,bounce,charge,split)
	local base=frame*C(0,.18*sin(pi*bounce),0)
	for _,j in joints do
		local key=j.part.Name
		local side=(key=="Casco_B" or key=="Orbita_B" or key=="Pendulo") and -1 or 1
		local offset=C(.54*side*split,1.18*side*split,0)*R(0,0,-.54*side*split)
		local motif=C()
		if key=="Aguja" then motif=R(0,0,math.rad(312*charge-312))
		elseif key=="Orbita_A" or key=="Orbita_B" then motif=R(0,side*charge*pi,side*.48*sin(charge*pi))
		elseif key=="Pendulo" then motif=R(0,0,.88*sin(charge*2*pi))
		elseif key=="Muelle" then motif=C(0,.22*sin(charge*pi),0)
		elseif key=="Motivo" then
			local family=j.part.Parent.Name:sub(1,3)
			if family=="H01" then motif=R(charge*pi*1.5,0,0)
			elseif family=="H02" then motif=R(-charge*.72,0,.23*sin(charge*pi))
			elseif family=="H03" then motif=R(0,0,.23*sin(charge*pi))
			elseif family=="H05" then motif=R(0,0,charge*pi*.5)
			elseif family=="H07" then motif=C(0,.25*charge,0)
			else motif=R(0,charge*.48,0) end
			if family=="H06" or family=="H05" or family=="H07" then
				j.part.Material=charge>.35 and Enum.Material.Neon or Enum.Material.SmoothPlastic
			end
		end
		j.part.CFrame=base*offset*j.at*motif*j.offset
		j.part.Transparency=split^2
	end
end

local masks={}
function Motion.mask(name)
	if not masks[name] then
		local ok,value=pcall(function()
			local bytes=Mesh.decode(require(script.Parent.PetMasks)[name])
			local img=assert(game.AssetService:CreateEditableImage({Size=Vector2.new(256,256)}))
			img:WritePixelsBuffer(Vector2.zero,img.Size,bytes)
			return img
		end)
		masks[name]=ok and value or false
	end
	return masks[name]
end
local origins={}
for _,row in {
	{V(.4,.63,0),"Oreja","Orejas","Cuernos","Astas","Antena","Cabezas","Orejeras"},
	{V(0,.83,0),"Brote","Cuerno","Prisma","Surtidor","Casco","Petalos","Hojas","Melena","Crin","Abanico","Aleta"},
	{V(.69,.03,-.18),"Guantes","Hombros","Pinzas","Alas","Aletas","Branquias","Concha"},
	{V(.62,.18,-.58),"Cola","Colas","Aguijon","Tuerca","Llave","Caparazon","Lomo","Plumas"},
	{V(.19,-.55,.1),"Muelle","Reloj","Pendulo","Tentaculos"},
} do for k=2,#row do origins[row[k]]=row[1] end end

function Motion.fx(rig)
	local info=rig.info
	local spec,p=info.spec,info.profile
	local root=rig.visual:FindFirstChild("Cara") or rig.visual:FindFirstChildWhichIsA("BasePart")
	local function at(pos)
		local a=Instance.new("Attachment")
		if not rig.joints then pos=V(pos.X,pos.Y,-pos.Z) end
		a.Position=root.CFrame:PointToObjectSpace(pos)
		a.Parent=root
		return a
	end
	local origin=at(spec and origins[spec.anclaje] or V(.44,.39,-.51))
	origin.Name=spec and spec.anclaje or "Relojería"
	local emitter=Instance.new("ParticleEmitter")
	emitter.Name="Motivo"
	emitter.Texture="rbxasset://textures/particles/sparkles_main.dds"
	local mask=spec and spec.mascara:match("([^/]+)%.png") or "estrella"
	local img=Motion.mask(mask)
	if img then pcall(function() emitter.TextureContent=Content.fromObject(img) end) end
	emitter.LightEmission=.76
	emitter.LightInfluence=0
	emitter.Rate=0
	emitter.Lifetime=NumberRange.new(p.vida_s)
	emitter.SpreadAngle=Vector2.new(70,70)
	emitter.Speed=NumberRange.new(1.1,1.9)
	emitter.RotSpeed=NumberRange.new(-105,105)
	emitter.LockedToPart=true
	emitter.Color=ColorSequence.new(info.b,info.a)
	emitter.Size=NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(.2,p.tamano_studs),NumberSequenceKeypoint.new(1,0)})
	emitter.Transparency=NumberSequence.new(.04,1)
	emitter.Parent=origin
	rig.emitter=emitter
	local burst=emitter:Clone()
	burst.Name="Pulso"
	burst.Enabled=false
	burst.Parent=origin
	rig.burst=burst
	rig.trails={}
	for j=1,info.trails do
		local trail=Instance.new("Trail")
		local mid=V((j-1)*.19*(j==3 and -1 or 1),-.18,-.47)
		trail.Attachment0=at(mid+V(0,.071,0))
		trail.Attachment1=at(mid-V(0,.071,0))
		trail.Color=ColorSequence.new(j==2 and info.a or info.b,info.a)
		trail.Lifetime=p.estela_s
		trail.FaceCamera=true
		trail.Transparency=NumberSequence.new(.15,1)
		trail.WidthScale=NumberSequence.new(1,0)
		trail.LightEmission=.83
		trail.MaxLength=6
		trail.Enabled=false
		trail.Parent=root
		rig.trails[j]=trail
	end
	-- Billboard masks are local luminous artwork. No light objects or added mesh triangles.
	local halo=Instance.new("BillboardGui")
	halo.Name="Orbita"
	halo.Size=UDim2.fromScale(2.58,2.58)
	halo.LightInfluence=0
	halo.Adornee=at(V(0,.04,-.61))
	halo.Parent=root
	rig.layers={}
	local function layer(key,angle,scale)
		local image=Instance.new("ImageLabel")
		image.BackgroundTransparency=1
		image.AnchorPoint=Vector2.new(.5,.5)
		image.Position=UDim2.fromScale(.5,.5)
		image.Size=UDim2.fromScale(scale,scale)
		image.ImageColor3=angle>0 and info.b or info.a
		image.ImageTransparency=.31
		local texture=Motion.mask(key)
		if texture then image.ImageContent=Content.fromObject(texture) end
		image.Parent=halo
		table.insert(rig.layers,{image,angle})
	end
	if info.level>=4 then layer(({"onda","esfera","aurora","cuarzo","eclipse"})[info.level-3],32,1) end
	if info.level>=6 then layer("esfera",-24,.9) end
	if info.level<4 then layer("brillo",0,.64) end
	rig.halo=halo
end

function Motion.budget(mobile)
	local p=Catalog.limits
	return {rate=mobile and p.tasa_total_acompanantes_movil or p.tasa_total_acompanantes_pc,
		trails=mobile and p.estelas_totales_movil or p.estelas_totales_pc,others=p.remotas_cercanas_con_fx,mobile=mobile}
end
function Motion.allocate(b,info,mine,distance,moving,low,quiet)
	local p=Catalog.limits
	if quiet or (not mine and (low or b.others<=0 or distance>p.medio_studs)) then return 0,0 end
	if not mine then b.others-=1 end
	local mid=distance>p.cercano_studs
	local rate=moving and info.profile.tasa_marcha or info.profile.tasa_reposo
	rate*= (mid and p.medio_escala or 1)*(b.mobile and p.movil_escala or 1)*(low and .5 or 1)
	local ribbons=math.min(b.trails,(b.mobile or mid) and 1 or 3,moving and not low and info.trails or 0)
	rate=math.min(rate,b.rate)
	b.rate-=rate
	b.trails-=ribbons
	return rate,ribbons
end
function Motion.update(rig,budget,dt,t,quiet,low)
	local ball=rig.ball
	local delta=ball.Position-rig.last
	rig.last=ball.Position
	local jump=delta.Magnitude>12
	local moving=not jump and V(delta.X,0,delta.Z).Magnitude>=dt*3
	local right=ball.CFrame.RightVector
	local bank=math.clamp((rig.right or right):Cross(right).Y/math.max(dt,.001)*-.052,-.29,.29)
	rig.right=right
	local age=t-rig.start
	local rate,n=Motion.allocate(budget,rig.info,rig.mine,rig.distance,moving,low,quiet)
	rig.emitter.Rate=rate
	rig.emitter.Enabled=rate>0
	if jump or (rate==0 and rig.lastRate~=0) then rig.emitter:Clear() rig.burst:Clear() end
	rig.lastRate=rate
	for i,trail in rig.trails do
		trail.Enabled=i<=n
		if jump or quiet then trail:Clear() end
	end
	if rig.enter then
		if rate>0 then rig.burst:Emit(rig.info.profile.pulso_equipar) end
		rig.enter=false
	end
	if moving and not rig.moving then rig.accel=t end
	rig.moving=moving
	rig.halo.Enabled=rig.mine or rate>0
	for _,layer in rig.layers do
		layer[1].Visible=layer[2]~=0 or quiet
		layer[1].Rotation=quiet and 0 or t*layer[2]%360
		layer[1].ImageTransparency=quiet and .62 or (rig.info.level>=6 and t-(rig.accel or -1)<.15 and .08 or .37)
	end
	local frame=ball.CFrame*R(0,math.pi,0)
	Motion.pose(rig,frame,t,moving,math.min(1,age/.29),bank,quiet)
	return rate,n
end
return Motion

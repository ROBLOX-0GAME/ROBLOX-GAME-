-- ART-036. Geometría visual de Plaza.blend en el anclaje original.
local Assets=game:GetService("AssetService")
local map=workspace:WaitForChild("Mapa")
local decor=map:WaitForChild("Decoracion")
local data=require(script.Parent.PlazaModel)
local V,C=Vector3.new,CFrame.new
local hex=Color3.fromHex
local root=Instance.new("Folder")
root.Name="PlazaViva"
root.Parent=workspace
local function visual(p)
	p.Anchored=true
	p.CanCollide=false
	p.CanQuery=false
	p.CanTouch=false
	p.CastShadow=false
	p.Parent=root
	return p
end
local function tile(name,pos,size,col)
	local p=Instance.new("Part")
	p.Name=name
	p.Size=size
	p.CFrame=pos
	p.Material=Enum.Material.SmoothPlastic
	p.Color=hex(col)
	return visual(p)
end
local gold,ink,cream="E4AD41","152344","FFF4DA"
local turquoise="0CBCC4"
-- ART-039. El suelo original marca los límites. Las juntas y los aros son locales.
local function pave(base)
	local size=base.Size
	base.Color=hex("F3E4CB")
	base.Material=Enum.Material.Marble
	local top=base.CFrame*C(0,size.Y/2,0)
	local nx,nz=math.round(size.X/9),math.round(size.Z/9)
	for i=1,nx-1 do
		tile("JuntaMarfil",top*C((i/nx-.5)*size.X,0,0),V(.068,.026,size.Z),"CCB797")
	end
	for i=1,nz-1 do
		tile("JuntaMarfil",top*C(0,0,(i/nz-.5)*size.Z),V(size.X,.026,.068),"CCB797")
	end
end
local function surround(p)
	local center=p.Position
	local function disc(radius,y,col)
		local d=tile("Anillo",C(center.X,y,center.Z)*CFrame.Angles(0,0,math.pi/2),V(.04,2*radius,2*radius),col)
		d.Shape=Enum.PartType.Cylinder
		return d
	end
	disc(33.5,.203,"BE8738")
	disc(33.24,.211,"FFE09A")
	disc(32.64,.219,"BF883A")
	disc(32.42,.227,"FAEDD5").Material=Enum.Material.Marble
	for i=0,47 do
		local major=i%4==0
		local at=C(center.X,.25,center.Z)*CFrame.Angles(0,i*math.pi/24,0)
		tile("Division",at*C(0,0,28.2),V(major and .21 or .075,.022,8.3),major and "DBB76C" or "DBC8A8")
	end
end
local function recolor(p)
	if not p:IsA("BasePart") then return end
	local n=p.Name
	if n=="Base" and p.Parent==map then pave(p)
	elseif n=="PlazaTarima" then p.Color=hex(cream) surround(p)
	elseif n=="PlazaAroDorado" then
		p.Material=Enum.Material.SmoothPlastic
		p.Color=hex(gold)
		p.Transparency=0
	elseif n:match("^CaminoPlot") then
		p.Color=hex("FFE8AC")
		for _,side in {-1,1} do
			tile("Orla",p.CFrame*C(side*2.52,.05,0),V(.46,.04,p.Size.Z),gold)
		end
	elseif n:match("^LineaPlot") then
		p.Color=hex(turquoise)
		p.Size=V(3.6,p.Size.Y,44.4)
		p.Material=Enum.Material.SmoothPlastic
		p.Transparency=0
	elseif n:match("^Chevron%d") then p.Color=hex("FFFFFF") end
end
for _,p in map:GetDescendants() do recolor(p) end
map.DescendantAdded:Connect(recolor)
for side=-1,1,2 do
	tile("Carril",C(side*7.64,.32,-16),V(.64,.08,64),gold)
	for i=1,9 do
		local z=-45+6*i
		tile("Marca",C(side*6.5,.339,z),V(.34,.05,3.25),cream)
	end
	for _,x in {43,76,107} do
		for k=1,3 do
			local p=tile("Jardín",C(x*side+(k-2)*3,.4,-37-(x%5)*3+k%2),V(5.2,3+k%2,5),"36B955")
			p.Shape=Enum.PartType.Ball
			local f=tile("Flor",p.CFrame*C(0,1.7,0),V(1.4,1.4,1.4),k==2 and gold or "FF61AE")
			f.Shape=Enum.PartType.Ball
		end
	end
end
-- Paseo de servicios. Los ramales acaban delante del mostrador real.
local shops={[-80]="FF9718",[-40]="F63583",[40]="0EC479",[80]="9D4FF0",[115]="0FB3FF"}
for _,side in {-1,1} do
	local edge=side<0 and 80 or 115
	local x=side*(edge+9.3)/2
	tile("Paseo",C(x,.22,-24),V(edge-9.3,.055,9),cream)
	for _,sign in {-1,1} do
		tile("Borde",C(x,.233,-24+sign*4.42),V(edge-9.3,.05,.35),gold)
	end
	for j=1,math.floor((edge-9)/5) do
		tile("Junta",C(side*(9.3+j*5),.25,-24),V(.09,.02,8.47),"F0C784")
	end
end
for x,tone in shops do
	tile("Acceso",C(x,.228,-14),V(8.5,.05,19),cream)
	tile("Guía",C(x,.249,-14),V(4.5,.04,19),turquoise)
	for _,side in {-1,1} do
		tile("Franja",C(x+side*3.88,.256,-14),V(.65,.05,19),gold)
	end
	local ring=tile("Destino",C(x,.272,-24)*CFrame.Angles(0,0,math.pi/2),V(.05,10,10),tone)
	ring.Shape=Enum.PartType.Cylinder
	local dial=tile("Dial",C(x,.31,-24)*CFrame.Angles(0,0,math.pi/2),V(.04,7.8,7.8),cream)
	dial.Shape=Enum.PartType.Cylinder
	for _,side in {-1,1} do
		tile("Dirección",C(x+side*1.05,.35,-24)*CFrame.Angles(0,side*.6,0),V(2.97,.045,.88),tone)
	end
end
for i=0,11 do for j=0,1 do
	tile("Meta",C((i-5.5)*1.19,.39,9+j*1.19),V(1.19,.06,1.19),(i+j)%2==0 and ink or "FFFFFF")
end end
-- Las mallas dinámicas comparten presupuesto con compañeros e iconos.
-- Versión nativa con las cotas y materiales del modelo exportado.
local function native()
	local c=data.colors
	local R=CFrame.Angles
	local origin=C(0,0,-70)
	local function piece(at,size,k,shape)
		local p=tile("Despertador",origin*at,size,c[k])
		p.Shape=shape or Enum.PartType.Block
		return p
	end
	local function disc(at,d,h,k)
		piece(at*R(0,0,math.pi/2),V(h,d,d),k,Enum.PartType.Cylinder)
	end
	local function oval(x,y,z,w,h,d,k)
		local p=piece(C(x,y,z),V(w,h,d),k)
		local mesh=Instance.new("SpecialMesh")
		mesh.MeshType=Enum.MeshType.Sphere
		mesh.Parent=p
	end
	disc(C(0,1,0),23,.96,1)
	disc(C(0,1.6,0),23.3,.62,2)
	for i=1,24 do
		piece(C(0,1.04,0)*R(0,i*math.pi/12,0)*C(0,0,11.48),V(1,.58,.23),2)
	end
	local face=C(0,13.38,0)
	for _,side in {-1,1} do
		piece(C(side*5.7,4,0)*R(0,0,side*.45),V(3,5.2,3.4),5)
		oval(side*6.45,2.72,0,3.8,1.65,4.1,5)
		local bell=C(side*9,22.37,0)*R(0,0,-side*.65)
		piece(bell*C(0,-3,0),V(.96,5,.96),4)
		piece(bell*C(0,3.2,0),V(1.8,1.8,1.8),8,Enum.PartType.Ball)
		piece(bell,V(8,6.2,7.5),6,Enum.PartType.Ball)
		disc(bell*C(0,-1.1,0),8.4,1,7)
		oval(side*3.35,13.7,3.8,1.8,3.08,.8,9)
		oval(side*3.35-.23,14.45,4.17,.68,.72,.45,10)
		oval(side*5,11.8,3.72,2.2,1.23,.55,11)
		piece(face*C(0,1.8,4.15)*R(0,0,-side*1.01)*C(0,3,0),V(.52,6,.48),4)
	end
	disc(C(0,24.26,0),1.52,2.4,4)
	disc(C(0,25.22,0),4.48,1.29,12)
	local front=R(0,math.pi/2,0)
	piece(face*front,V(5.85,20,20),2,Enum.PartType.Cylinder)
	piece(face*C(0,0,3)*front,V(.5,18.4,18.4),1,Enum.PartType.Cylinder)
	piece(face*C(0,0,3.27)*front,V(.43,17.5,17.5),3,Enum.PartType.Cylinder)
	for i=1,12 do
		piece(face*R(0,0,i*math.pi/6)*C(0,7.55,3.55),V(.44,1.35,.21),4)
	end
	oval(0,15.18,4.15,1.68,1.68,1,4)
	oval(0,10.35,3.74,4,3.7,.81,9)
	piece(C(0,11.68,4.04),V(4.2,1.98,.56),3)
	oval(0,9.37,4.08,2.48,1.04,.44,11)
end
local function build()
	local bytes=game:GetService("EncodingService"):Base64Decode(buffer.fromstring(data.raw))
	local mesh=assert(Assets:CreateEditableMesh(),"Presupuesto de malla")
	local ids,colors={},{}
	for i,col in data.colors do colors[i]=mesh:AddColor(hex(col),1) end
	for i=0,data.count-1 do
		local o=i*6
		ids[i]=mesh:AddVertex(V(buffer.readi16(bytes,o),buffer.readi16(bytes,o+2),buffer.readi16(bytes,o+4))/1000)
	end
	for i=data.count*6,buffer.len(bytes)-7,7 do
		local face=mesh:AddTriangle(ids[buffer.readu16(bytes,i)],ids[buffer.readu16(bytes,i+2)],ids[buffer.readu16(bytes,i+4)])
		local col=colors[buffer.readu8(bytes,i+6)]
		mesh:SetFaceColors(face,{col,col,col})
	end
	local p=Assets:CreateMeshPartAsync(Content.fromObject(mesh),{CollisionFidelity=Enum.CollisionFidelity.Box})
	p.Name="Despertador"
	p.Color=hex("FFFFFF")
	p.Material=Enum.Material.SmoothPlastic
	p.CFrame=C(0,data.height,-70)
	visual(p)
end
local function finish()
	root:SetAttribute("RelojListo",true)
	local function hide(o)
		if not o:IsA("BasePart") then return end
		if o.Name=="TorreHalo" or o.Name=="TorreEstrella" or o:FindFirstAncestor("Visual_mdl_torre_reloj") or o:FindFirstAncestor("mdl_torre_reloj") then o.LocalTransparencyModifier=1 end
	end
	for _,o in decor:GetDescendants() do hide(o) end
	decor.DescendantAdded:Connect(hide)
end
local useMesh=script:GetAttribute("UsarMallaEditable")==true
if not useMesh or not pcall(build) then native() end
finish()

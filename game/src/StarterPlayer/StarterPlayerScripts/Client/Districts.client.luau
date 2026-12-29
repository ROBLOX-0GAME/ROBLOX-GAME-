-- ART-024. Decoración local, sin modificar la simulación de HouseService.
local run = game:GetService("RunService")
-- ART-030. La decoración es local y no cambia la física del servidor.

local catalog = game:GetService("HttpService"):JSONDecode(require(script.Parent.DistrictsGeometry))
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local gameData = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("GameData"))
local zones = workspace:WaitForChild("Mapa"):WaitForChild("Zonas")
local root = Instance.new("Folder")
root.Name = "Distritos"
root.Parent = workspace
local V, C, R = Vector3.new, CFrame.new, CFrame.Angles
local rad = math.rad
local blocks = {b=Enum.PartType.Block, s=Enum.PartType.Ball}
local templates = {}
local accents = {"FF8626","FF4C63","13C8FF","E7AF30","22D38D","00ADFF","FFB92C","00D6B9","E477FF","FF503C","FF81BA","FFD23C"}
local green = Color3.fromRGB(48,151,104)

local function part(parent, at, size, color, shape)
	local o = Instance.new("Part")
	o.Anchored = true
	o.CanTouch = false
	o.CanCollide = false
	o.CanQuery = false
	o.Size, o.CFrame, o.Color = size, at, color
	o.Material = Enum.Material.SmoothPlastic
	o.Shape = shape or Enum.PartType.Block
	o.TopSurface, o.BottomSurface = Enum.SurfaceType.Smooth, Enum.SurfaceType.Smooth
	o.CastShadow = size.Magnitude > 3
	o.Parent = parent
	return o
end

local function sign(o, text)
	local face = Instance.new("SurfaceGui")
	face.Name = "Placa"
	face.Face = Enum.NormalId.Front
	face.CanvasSize = Vector2.new(720,186)
	face.LightInfluence = 0
	face.MaxDistance = 120
	local label = Instance.new("TextLabel")
	label.Size = UDim2.fromScale(.94,.86)
	label.Position = UDim2.fromScale(.03,.07)
	label.BackgroundTransparency = 1
	label.TextScaled = true
	label.TextColor3 = Color3.fromRGB(255,239,181)
	label.Font = Enum.Font.GothamBold
	label.Text = text
	label.Parent = face
	face.Parent = o
end

-- Compilar las transformaciones una sola vez, en coordenadas locales.
for n,style in catalog do
	local accent=Color3.fromHex(accents[n])
	local palette, entries = {}, {}
	for i,hex in style[1] do palette[i-1] = Color3.fromHex(hex) end
	palette[4]=palette[4]:Lerp(accent,.65)
	palette[0]=palette[0]:Lerp(Color3.fromHex("FFF7DF"),n==4 and .5 or .17)
	for _,row in style[2] do
		local key,x,y,z,w,h,d,angle,kind,axis = table.unpack(row)
		local a = rad(angle)
		local at = C(x,y,z) * R(axis=="X" and a or 0,0,axis=="Z" and a or 0)
		local size, shape = V(w,h,d),blocks[kind]
		if kind == "c" then
			size,shape = V(d,h,w),Enum.PartType.Cylinder
			at *= R(0,math.pi/2,0)
		end
		table.insert(entries,{at=at,size=size,shape=shape,key=key,plate=(x==0 and y==10.44)})
	end
	templates[n] = {palette=palette,entries=entries}
end

local function landscaping(model,origin,n,p,index)
	local function add(x,y,z,w,h,d,col,form,angle)
		return part(model,origin*C(x,y,z)*R(0,0,rad(angle or 0)),V(w,h,d),col,form)
	end
	local orb = Enum.PartType.Ball
	-- Remates de los jardines, fuera del paso a la puerta.
	for _,side in {-1,1} do
		local x=side*11.55
		add(x,1.6,-16.6,.65,3.2,.65,p[2])
		add(x,3.18,-16.6,1.08,.27,1.08,p[4])
		add(x,3.72,-16.6,1,1,1,Color3.fromHex("FFF4AD"),orb)
		if n==4 then
			add(x,4.5,-16.6,.37,.94,.37,p[4])
			add(x,5,-16.6,.63,.63,.63,p[4],orb)
		end
	end
	local blossom = n==11 and Color3.fromRGB(255,159,187) or p[10]
	for _,s in {-1,1} do
		-- Dos hileras de jardineras delimitan la entrada, nunca el eje central.
		add(8*s,.66,-16.6,6,.92,2.55,p[2])
		for i=-1,1 do
			add(8*s+i*1.8,1.46,-16.6,2.42,1.65,2.62,blossom,orb)
			add(8*s+i*1.8,2,-17.25,.84,.88,.83,i==0 and p[4] or p[11],orb)
		end
		local x = s*16
		local z = -8 + ((index + s)%3)*5
		if n==6 or n==8 then
			add(x,6,z,1.1,12,1.1,p[7])
			for k=1,6 do
				local a = k*math.pi/3
				part(model,origin*C(x,12,z)*R(0,a,0)*C(2.8,0,0)*R(0,0,-.23),V(7,1.25,2.7),green,orb)
			end
		elseif n==9 or n==12 then
			for i=-1,1 do
				local h = 11-5*math.abs(i)
				add(x+i*2.2,h/2,z,2.15,h,2.12,p[1],nil,-12*i)
				add(x+i*2.85,h,z,1.68,1.68,2,p[5],nil,45)
			end
		elseif n==2 or n==7 or n==10 then
			add(x,1,z,4,2,4,p[2])
			add(x,5,z,2,7,2,p[3])
			add(x,8.4,z,3.3,.6,3.3,p[4])
			add(x,10.3,z,2.9,2.9,2.9,p[5],nil,45)
		else
			add(x,4,z,1.6,8,1.6,p[7])
			add(x,7.7,z,8.8,7.4,8.7,blossom,orb)
			add(x+1.3,10.5,z,6.6,6.8,6.8,blossom:Lerp(p[6],.22),orb)
		end
		-- Un fondo propio detrás de cada casa, lejos de la ruta del dueño.
		local h=19+((n+index+s)%4)*4
		if n==7 or n==9 or n==12 then
			add(x,h*.5,48,16,h,15,p[2])
			for i=-1,1 do add(x+i*4,h*.5,40.3,2.2,h-3,.5,p[5]) end
		else
			add(x,-4,48,46,h*1.58,43,blossom:Lerp(p[1],.28),orb)
		end
	end
end

local active = {}
local function unload(house)
	local info = active[house]
	if not info then return end
	for o,alpha in info.hidden do
		if o.Parent then o.Transparency=alpha end
	end
	if info.bill and info.bill.Parent then info.bill.Enabled=info.enabled end
	info.model:Destroy()
	active[house]=nil
end

local function build(house,n,index,floor,door)
	local visual = house:FindFirstChild("Visual_"..gameData.Zones[n].houseAsset)
	if not visual or not visual.Name:match("^Visual_mdl_casa_") then return end
	local origin = CFrame.lookAt(V(floor.Position.X,0,floor.Position.Z),V(door.Position.X,0,door.Position.Z))
	local template = templates[n]
	local palette = template.palette
	local model = Instance.new("Folder")
	model.Name=string.format("Zona%02d_Casa%d",n,index)
	for _,entry in template.entries do
		local tone=palette[entry.key]
		if entry.key==0 and index%2==0 then tone=tone:Lerp(palette[5],.22) end
		local o=part(model,origin*entry.at,entry.size,tone,entry.shape)
		if entry.key==8 then
			o.Material=Enum.Material.Neon
			if entry.at.Y>11 then
				local light=Instance.new("PointLight")
				light.Range,light.Brightness,light.Color=16,1.4,palette[8]
				light.Parent=o
			end
		end
		if entry.plate then sign(o,gameData.Zones[n].owners[index] or house.Name) end
	end
	landscaping(model,origin,n,palette,index)
	local bill = door:FindFirstChildOfClass("BillboardGui")
	local info={hidden={},model=model,bill=bill,enabled=bill and bill.Enabled}
	for _,o in visual:GetDescendants() do
		if o:IsA("BasePart") then
			info.hidden[o]=o.Transparency
			o.Transparency=1
		end
	end
	if bill then bill.Enabled=false end
	model.Parent=root
	active[house]=info
end

-- La cámara puede separarse del avatar durante una cinemática o una inspección.
-- La banda de 45 studs evita reconstruir al cruzar repetidamente el límite.
-- Tramos cortos que se generan solo alrededor de la cámara.
local streets = Instance.new("Folder")
streets.Name = "Paseos"
streets.Parent = workspace
local sections,limits={},{}
local function avenue(segment,n,z)
	local folder=Instance.new("Folder")
	folder.Name="Tramo"..segment
	local p=templates[n].palette
	local rng=Random.new(segment+170)
	local function place(x,y,d,w,h,l,col,shape,turn)
		return part(folder,C(x,y,z+d)*R(0,0,rad(turn or 0)),V(w,h,l),col,shape)
	end
	local orb=Enum.PartType.Ball
	for _,s in {-1,1} do
		-- Las franjas terminan en el borde del asfalto, fuera de los pedestales.
		place(s*10.68,.376,0,.68,.046,60,p[4])
		for i=-1,1 do
			place(s*8.95,.379,20*i,.34,.048,6,p[6])
		end
		local x=s*87
		if n==6 or n==8 then
			-- La orilla es solo decorativa y queda detrás de las casas.
			place(106*s,.247,0,74,.075,60,n==6 and Color3.fromRGB(32,153,201) or Color3.fromRGB(33,200,189))
			for j=1,6 do
				place(s*rng:NextInteger(75,121),.307,rng:NextInteger(-28,28),rng:NextInteger(3,9),.04,.44,p[5])
			end
			if n==6 then
				place(x,1.54,0,9,3,22,p[1])
				place(x,3.24,0,9.3,.67,22.5,p[6])
				place(x,4.97,-3,7,3,10,p[6])
				place(x,5.36,-3,7.25,1.41,10.2,p[5])
				place(x,7,-3,7.65,.48,11,p[6])
				place(x,10,2,.45,14,.45,p[2])
				place(x,15.8,4.35,.16,2.68,4.7,p[3])
			else
				for j=-1,1 do
					place(s*(98+j*7),1,j*14,19,7,21,p[9],orb)
					place(s*(98+j*7),6,j*14,1,10,1,p[7])
					place(s*(98+j*7),12,j*14,10,5,9,green,orb)
				end
			end
		elseif n==7 or n==9 or n==12 then
			for i=-1,1 do
				local height=rng:NextInteger(16,45)
				local side=s*(81+8*math.abs(i))
				place(side,height/2,i*19,13,height,15,p[2])
				place(side,height,i*19,14,1,16,p[4])
				if n==9 then
					place(side,height+3,i*19,9.25,9.25,13,p[1],nil,45)
				elseif n==12 then
					place(side,height+4,i*19,4,6,4,p[1])
					place(side,height+9,i*19,4,4,4,p[4],nil,45)
				end
				for d=-1,1 do
					place(side-s*6.6,height/2,i*19+4*d,.3,height-4,1.66,p[5])
				end
			end
		else
			local color=({[1]=green,[2]=p[7],[3]=Color3.fromRGB(122,185,105),
				[4]=Color3.fromRGB(143,122,190),[5]=p[1],[10]=p[4],[11]=Color3.fromRGB(237,133,159)})[n]
			for j=-1,1 do
				local shift = rng:NextInteger(0,7)
				local height = rng:NextInteger(7,15)
				place(x+s*shift,height/2,20*j,1.85,height,1.85,p[7])
				place(x+s*shift,height,20*j,15,13,16,color,orb)
				place(x+s*shift,height+5,20*j,11,10,11,color:Lerp(p[6],.22),orb)
			end
			if n==2 then
				place(102*s,12,0,7,24,7,p[2])
				for y=16,24,4 do place(102*s,y,0,7.4,1.5,7.4,p[3]) end
			end
		end
	end
	folder.Parent=streets
	sections[segment]=folder
end

local function updateStreet(z)
	local here=math.floor((z-30)/60)
	for index,section in sections do
		if math.abs(index-here)>4 then
			section:Destroy()
			sections[index]=nil
		end
	end
	for _,offset in {0,1,-1,2,-2,3,-3} do
		local index=here+offset
		if index<0 or sections[index] then continue end
		local mid=60+index*60
		local district=nil
		for n,range in limits do
			if mid>=range.start and mid<range.finish then district=n break end
		end
		if district then avenue(index,district,mid) end
	end
end

-- Las farolas originales se espaciaron cada 60 studs sin tener en cuenta
-- los accesos. Solo desplazar elementos decorativos sin colisión.
local function clearWalkways()
	local decor = zones.Parent:WaitForChild("Decoracion")
	local entries = {}
	for _,zone in zones:GetChildren() do
		for _,number in {1,3} do
			local house = zone:WaitForChild("Casa"..number,10)
			if house and house:FindFirstChild("Piso") then
				table.insert(entries,house.Piso.Position.Z)
			end
		end
	end
	local function reposition(lamp)
		if lamp.Name~="Visual_mdl_farola" or not lamp:IsA("Model") then return end
		local pivot = lamp:GetPivot()
		for _,z in entries do
			local dz = pivot.Position.Z-z
			if math.abs(dz) >= 6 then continue end
			for _,child in lamp:GetDescendants() do
				if child:IsA("BasePart") and child.CanCollide then return end
			end
			local edge = dz<0 and -8 or 8
			lamp:PivotTo(pivot+V(0,0,edge-dz))
			return
		end
	end
	decor.ChildAdded:Connect(reposition)
	for _,lamp in decor:GetChildren() do reposition(lamp) end
end
task.spawn(clearWalkways)

local elapsed = 0
run.Heartbeat:Connect(function(dt)
	elapsed += dt
	if elapsed < .12 or not workspace.CurrentCamera then return end
	elapsed=0
	local center=workspace.CurrentCamera.CFrame.Position
	local quiet=script.Parent:GetAttribute("ReducirDetalle")
	local pending={}
	for house in active do
		local floor=house:FindFirstChild("Piso")
		if not floor or not house:IsDescendantOf(zones) or (floor.Position-center).Magnitude>(quiet and 117 or 195) then unload(house) end
	end
	for _,zone in zones:GetChildren() do
		local n=tonumber(zone.Name:match("^Zona(%d+)_"))
		if not templates[n] then continue end
		if not limits[n] then
			local post=zone:FindFirstChild("CartelZona")
			local last=zone:FindFirstChild("Casa3")
			local back=last and last:FindFirstChild("Piso")
			if post and back then limits[n]={start=post.Position.Z-4,finish=back.Position.Z+45} end
		end
		for index=1,4 do
			local house=zone:FindFirstChild("Casa"..index)
			if not house or active[house] then continue end
			local floor,door=house:FindFirstChild("Piso"),house:FindFirstChild("Puerta")
			if not floor or not door then continue end
			local distance=(floor.Position-center).Magnitude
			if distance<(quiet and 91 or 150) then table.insert(pending,{distance,house,n,index,floor,door}) end
		end
	end
	updateStreet(center.Z)
	table.sort(pending,function(a,b) return a[1]<b[1] end)
	for i=1,math.min(#pending,2) do build(table.unpack(pending[i],2)) end
end)

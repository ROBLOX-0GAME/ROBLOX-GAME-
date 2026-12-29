-- ART-023 | Prueba de dirección de arte. El servidor conserva la geometría jugable.
local RunService = game:GetService("RunService")
-- ART-030. La decoración es local y no cambia la física del servidor.
local player = game:GetService("Players").LocalPlayer
local lighting = game:GetService("Lighting")
local rgb = Color3.fromRGB
local vec = Vector3.new
local cf = CFrame.new
local rot = CFrame.Angles
local rad = math.rad
local function make(class, parent, props)
	local o = Instance.new(class)
	for k,v in props do o[k] = v end
	o.Parent = parent
	return o
end

local function trim(parent, radius, color)
	local corner = parent:FindFirstChildOfClass("UICorner") or make("UICorner",parent,{})
	corner.CornerRadius = UDim.new(0,radius)
	local edge = parent:FindFirstChildOfClass("UIStroke") or make("UIStroke",parent,{})
	edge.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	edge.Color,edge.Thickness,edge.Transparency = color,1.7,.08
end

local function gradient(parent, top, bottom)
	local grad = parent:FindFirstChildOfClass("UIGradient") or make("UIGradient",parent,{})
	grad.Color = ColorSequence.new(top,bottom)
	grad.Rotation = 90
end

local function solid(parent,name,size,at,tone,shape)
	local o = Instance.new("Part")
	o.Name = name
	o.Anchored = true
	o.CanTouch, o.CanQuery, o.CanCollide = false,false,false
	o.TopSurface, o.BottomSurface = Enum.SurfaceType.Smooth,Enum.SurfaceType.Smooth
	o.Size, o.CFrame, o.Color = size,at,tone
	o.Material = Enum.Material.SmoothPlastic
	o.Shape = shape or Enum.PartType.Block
	o.Parent = parent
	return o
end

local function lettering(panel,text,tint)
	local face = make("SurfaceGui",panel,{
		Name="Inscripción",Face=Enum.NormalId.Front,SizingMode=Enum.SurfaceGuiSizingMode.PixelsPerStud,
		PixelsPerStud=32,LightInfluence=0,MaxDistance=165,
	})
	make("TextLabel",face,{
		Position=UDim2.fromScale(.05,.07),Size=UDim2.fromScale(.9,.86),BackgroundTransparency=1,
		Text=text,TextScaled=true,TextColor3=tint,Font=Enum.Font.GothamBlack,
	})
end

local function square(map,scene,c)
	local block = Enum.PartType.Block
	local ball = Enum.PartType.Ball
	local function piece(name, at, w,h,d, tint, form)
		return solid(scene,name,vec(w,h,d),at,tint,form or block)
	end
	local function disc(x,z,y,r,tint)
		piece("Esfera",cf(x,y,z)*rot(0,0,math.pi/2),.045,r*2,r*2,tint,Enum.PartType.Cylinder)
	end
	-- Esfera de suelo. Las agujas de las diez y diez quedan libres de los bancos.
	disc(0,-70,.24,19,c.trim)
	disc(0,-70,.28,18.5,c.gold)
	disc(0,-70,.32,17.9,c.snow)
	disc(0,-70,.36,14.1,c.roof)
	disc(0,-70,.40,13.7,c.snow)
	for i=1,60 do
		local m = i%5==0
		local a = math.pi*i/30
		piece("Minutero",cf(0,.37,-70)*rot(0,a,0)*cf(0,0,16),m and .66 or .19,.08,m and 2.9 or 1.26,m and c.gold or c.snow)
	end
	for _,dir in {-1,1} do
		piece("Manecilla",cf(0,.46,-70)*rot(0,dir*1.06,0)*cf(0,0,6),1,.08,12,c.gold)

	end
	-- Camino continuo hacia la primera zona.
	piece("Sendero",cf(0,.306,-19),15,.055,67,rgb(255,49,77))
	for side=-1,1,2 do
		piece("Línea",cf(7.25*side,.3,-19),.25,.06,67,c.gold)
		for i=1,16 do
			piece("Adoquín",cf(8.37*side,.24,-53+4*i),1.85,.055,3.82,i%2==0 and c.plaster or c.snow)
		end

	end
	local function tree(x,z,s)
		local at = cf(x,0,z)
		piece("Maceta",at*cf(0,.88,0),6,1.4,6,c.trim)
		piece("Borde",at*cf(0,1.62,0),6.24,.32,6.24,c.gold)
		piece("Césped",at*cf(0,1.9,0),5.88,.44,5.88,c.leaf)
		piece("Tronco",at*cf(0,4.4,0),1.15,6.8,1.15,c.oak)
		piece("Copa",at*cf(0,7*s,0),8*s,7*s,8*s,c.shadow,ball)
		piece("Copa",at*cf(-1,9*s,0),7*s,7*s,7*s,c.bush,ball)
		piece("Copa",at*cf(2.1,8.7*s,0),5*s,4.7*s,5*s,c.leaf,ball)
	end
	for _,side in {-1,1} do
		for _,x in {23,60,98} do tree(x*side,3,1.2) end
		for _,z in {-54,-35,-13} do tree(side*29,z,1) end
		local x=side*14.85
		piece("Portal",cf(x,8,12.8),2.4,16,2.6,c.trim)
		piece("Luz",cf(x,8,11.4),.6,13,.4,c.tile).Material=Enum.Material.Neon
		for _,y in {1,14.7,17} do
			piece("Remate",cf(x,y,12.8),3.9,1,3.9,c.sun)
		end
		piece("Gema",cf(x,19,12.8)*rot(0,0,math.pi/4),2.6,2.6,2.6,c.glass)
	end
	lettering(piece("Arco",cf(0,16.5,12.8),29.5,2.5,2.1,c.trim),"S A L I D A",c.gold)
	local spawnPad = map:FindFirstChild("Aparicion",true)
	if spawnPad and spawnPad:IsA("BasePart") then
		spawnPad.Color=c.trim
		spawnPad.Material=Enum.Material.SmoothPlastic
		disc(0,-30,1.035,4.76,c.gold)
		disc(0,-30,1.07,4.53,c.ink)
		for k=1,12 do
			piece("Marca",cf(0,1.13,-30)*rot(0,math.pi*k/6,0)*cf(0,0,3.97),.26,.055,.67,c.gold)
		end
		for side=-1,1,2 do
			piece("Avance",cf(side*1.02,1.13,-30)*rot(0,side*.57,0),2.65,.09,.62,c.tile)
		end
	end
	piece("Perfil",cf(0,17.85,12.8),29.5,.33,2.3,c.gold)
	local accents = {[-80]=rgb(255,151,24),[-40]=rgb(246,53,131),[40]=rgb(14,196,121),[80]=rgb(157,79,240),[115]=rgb(15,179,255)}
	local names = {[-80]="TIENDA",[-40]="ROBUX",[40]="CRIADERO",[80]="CRONÓMETRO",[115]="MOCHILA"}
	for x,tint in accents do
		lettering(piece("Rótulo",cf(x,10,.42),14.8,2.2,.34,c.ink),names[x],c.snow)
		piece("Orla",cf(x,11.17,.42),15.3,.22,.44,tint)
		disc(x,-.4,.24,6.15,c.ink)
		disc(x,-.4,.28,5.76,tint)
		disc(x,-.4,.32,5.2,c.trim)
		for i=-4,4 do
			local col = i%2==0 and tint or c.snow
			piece("Lona",cf(x+i*2,10.65,5)*rot(rad(-14),0,0),2,.42,8.5,col)
			piece("Faldón",cf(x+i*2,9.27,.91),2,.84,.52,col)
		end
		for side=-1,1,2 do
			piece("Pilar",cf(x+side*8.47,4.75,1),.73,9.5,.73,c.trim)
			piece("Capitel",cf(x+side*8.47,1,1),1.3,1.67,1.3,c.gold)
		end
	end
	local function formatSign(bill)
		if not bill:IsA("BillboardGui") or not bill.Parent or not bill.Parent:IsA("BasePart") then return end
		local base = bill.Parent
		if base.Name=="CartelSalida" then
			bill.StudsOffset=vec(0,9,0)
			bill.MaxDistance=88
			return
		end
		local x = math.round(base.Position.X)
		if base.Name~="CartelBase" and not (base.Name=="Mostrador" and math.abs(base.Position.Z-8)<1) and not (x==0 and math.abs(base.Position.Z-14)<2) then return end
		local labels={}
		for _,v in bill:GetChildren() do
			if v:IsA("TextLabel") then table.insert(labels,v) end
		end
		if #labels<2 then return end
		table.sort(labels,function(a,b) return a.Position.Y.Scale < b.Position.Y.Scale end)
		local baseSign = base.Name=="CartelBase"
		bill.MaxDistance = baseSign and 36 or 32
		bill.Size=UDim2.fromOffset(172,52)
		bill.AlwaysOnTop=true
		local bg = make("Frame",bill,{Size=UDim2.fromScale(1,1),BackgroundColor3=c.ink,BackgroundTransparency=.07})
		trim(bg,13,accents[x] or c.gold)
		for i,label in labels do
			label.Parent=bg
			label.Size=UDim2.new(1,-12,0,21)
			label.AnchorPoint=Vector2.zero
			label.Position=UDim2.fromOffset(6,4+(i-1)*22)
			label.TextScaled=true
			label.TextStrokeTransparency=1
			label.TextColor3=i==1 and c.gold or c.snow
			make("UITextSizeConstraint",label,{MaxTextSize=i==1 and 16 or 12})
		end
	end
	for _,v in map:GetDescendants() do
		if v:IsA("BillboardGui") then formatSign(v) end
	end
	map.DescendantAdded:Connect(function(o)
		if o:IsA("BillboardGui") then task.defer(formatSign,o) end
	end)
end

local function village()
	local map = workspace:WaitForChild("Mapa")
	local plots = map:WaitForChild("Plots")
	local data = game:GetService("HttpService"):JSONDecode(require(script.Parent.AtelierGeometry))
	local colors = {}
	for k,v in data.colors do colors[k] = Color3.fromHex(v) end
	local scene = make("Folder",workspace,{Name="BarrioRelojero"})
	task.spawn(square,map,scene,colors)
	local function garden(plot)
		local floor = plot:WaitForChild("Suelo",10)
		if not floor or scene:FindFirstChild(plot.Name) then return end
		local group = make("Folder",scene,{Name=plot.Name})
		local origin = floor.CFrame * cf(0,-.3,0)
		local tones = {rgb(255,49,77),rgb(255,138,25),rgb(255,211,36),rgb(15,218,136),rgb(19,200,255),rgb(168,86,255)}
		local number=string.format("%02d",tonumber(plot.Name:match("%d+")) or 0)
		local roof = tones[tonumber(plot.Name:match("%d+"))] or colors.roof
		for _,p in data.parts do
			local name,key,x,y,z,w,h,d,angle,kind,pitch = table.unpack(p)
			local tone = (key=="roof" or key=="red") and roof or colors[key]
			if name=="Vidrio" then tone=rgb(85,205,255):Lerp(roof,.11) end
			if name=="Casa" then tone=colors.snow:Lerp(roof,.16) end
			local at = origin * cf(x,y,z) * rot(0,0,rad(angle)) * rot(rad(pitch),0,0)
			local size,shape = vec(w,h,d),Enum.PartType.Block
			if kind == "D" then
				shape,size = Enum.PartType.Cylinder,vec(d,h,w)
				at *= rot(0,math.pi/2,0)
			elseif kind == "S" then
				shape = Enum.PartType.Ball
			elseif name == "Ruta" then
				at = origin * cf(x,.278,z) * rot(0,rad(angle),0)
			end
			local part = solid(group,name,size,at,tone,shape)
			if (key == "glow" and name ~= "Ruta") or name == "Ribete" then part.Material = Enum.Material.Neon end
			if size.Magnitude < 2 then part.CastShadow = false end
		end
		-- Fachada de relojería. Las torres quedan detrás de los límites del taller.
		local function front(name,x,y,z,w,h,d,c,a,shape)
			local p=solid(group,name,vec(w,h,d),origin*cf(x,y,z)*rot(0,0,rad(a or 0)),c,shape)
			p.CastShadow=false
			return p
		end
		local accent=roof:Lerp(colors.ink,.38)
		local orb=Enum.PartType.Ball
		local style=(tonumber(number)-1)%3
		front("Campanario",0,14.9,21,9,7,5,roof)
		front("Corona",0,18.6,21,10,.62,6,colors.gold)
		front("Corona",0,19.2,21,8.7,.65,5.6,accent)
		front("Remate",0,20.2,21,2,2,2,colors.sun,0,orb)
		for _,side in {-1,1} do
			local x=side*14.8
			local top=13.4+style*.8
			front("Torre",x,top/2,20,3.6,top,5.4,colors.snow)
			front("Banda",x,6.1,17.22,2.96,10,.25,roof)
			front("Ventanilla",x,7.5,17,1.72,5,.27,colors.ink)
			front("Luz",x,7.5,16.81,1.12,4.45,.18,colors.glow)
			for _,y in {2.2,7.5,11.2} do
				front("Latón",x,y,16.63,3.1,.29,.29,colors.sun)
			end
			for i=0,3 do
				front("Teja",x,top+i*.78,20,4.8-i*.94,.83,6-i,i==0 and colors.gold or i==1 and accent or roof)
			end
			front("Perla",x,top+3.34,20,1.47,1.47,1.47,colors.sun,0,orb)
			front("Alero",side*9.4,13.17,18.1,10,.62,1,colors.gold,-side*16)
			front("Letrero",side*8.8,10.35,16.9,7.9,2.27,.34,colors.ink)
			local board=front("Insignia",side*8.8,10.35,16.67,7.44,1.93,.14,accent)
			lettering(board,side>0 and "TALLER" or "N.º "..number,colors.snow)
			for i=1,4 do
				front("Bordado",side*4.24,.643,11-i*5,.27,.06,4.7,roof)
			end
		end
		-- Alfombra de acceso con orla. El suelo físico sigue siendo el original.
		solid(group,"Paseo",vec(8.55,.032,22.4),origin*cf(0,.216,-31.3),colors.ink)
		solid(group,"Alfombra",vec(7.24,.035,22.35),origin*cf(0,.225,-31.3),roof:Lerp(colors.ink,.38))
		for _,side in {-1,1} do
			for i=1,5 do
				local pos = origin*cf(side*(18.8+math.sin(i)),1.37,-26+i*7)
				solid(group,"Seto",vec(4,3.2,8),pos,colors.shadow,Enum.PartType.Ball)
				solid(group,"Seto",vec(3.2,2.95,6),pos*cf(-side*.44,.55,1),colors.bush,Enum.PartType.Ball)
			end
			for i=0,2 do
				local pos = origin*cf(side*(10.5+i*4.3),.64,-22.1)
				solid(group,"Parterre",vec(5.2,1.8,3.7),pos,colors.bush,Enum.PartType.Ball)
				solid(group,"Flores",vec(1.5,1.15,1.38),pos*cf(.7,.95,-.55),i%2==0 and colors.rose or colors.gold,Enum.PartType.Ball)
			end
		end
		-- Losetas de acceso con medallones de latón junto a cada carril.
		for _,side in {-1,1} do
			for i=1,6 do
				local at = origin*cf(side*6.3,.22,-19.16-i*3.64)
				solid(group,"Loseta",vec(3.85,.05,3.54),at,i%2==0 and rgb(227,174,121) or rgb(249,212,162))
				solid(group,"Incrustación",vec(.65,.025,.65),at*cf(0,.035,0)*rot(0,math.pi/4,0),colors.oak)
			end
		end
		-- El letrero original cambia cuando el servidor asigna o libera la parcela.
		for _,z in {-19} do
			local sign=solid(group,"Numero",vec(4.2,2.2,.27),origin*cf(-11.5,4.7,z),colors.ink)
			lettering(sign,number,colors.gold)
		end
		local plate = solid(group,"Panel",vec(3.46,1.38,.12),origin*cf(14,2.82,-17.88),colors.ink)
		lettering(plate,"MEJORAS",colors.gold)
		local sign = plot:WaitForChild("Cartel")
		local function reframe(bill)
			if not bill:IsA("BillboardGui") then return end
			bill.Size = UDim2.fromOffset(128,27)
			bill.StudsOffset = Vector3.zero
			bill.Adornee = plot:WaitForChild("PanelDelPlot")
			bill.StudsOffsetWorldSpace = vec(0,3.35,0)
			bill.MaxDistance = 42
			bill.AlwaysOnTop = true
			local owner = plot:WaitForChild("Taller"):GetAttribute("OwnerUserId")
			local user = owner and game.Players:GetPlayerByUserId(owner)
			local label = make("TextLabel",bill,{
				Name="Propietario",Size=UDim2.fromScale(1,1),TextScaled=true,
				Font=Enum.Font.GothamBold,BackgroundColor3=colors.ink,TextColor3=colors.snow,
				Text=number.."  ·  "..(user and "Taller de "..user.DisplayName or (owner and "Taller" or "Taller libre")),
			})
			trim(label,12,owner and colors.gold or colors.tile)
			make("UIPadding",label,{PaddingLeft=UDim.new(0,10),PaddingRight=UDim.new(0,10)})
			make("UITextSizeConstraint",label,{MaxTextSize=14})
			for _,v in bill:GetChildren() do if v ~= label and v:IsA("GuiObject") then v.Visible = false end end
		end
		sign.ChildAdded:Connect(function(bill) task.defer(reframe,bill) end)
		for _,bill in sign:GetChildren() do reframe(bill) end
	end
	plots.ChildAdded:Connect(garden)
	for _,plot in plots:GetChildren() do
		task.spawn(garden,plot)
		task.wait()
	end
	-- Siluetas fuera del área jugable. Dejar despejada la salida hacia las zonas.
	local rng = Random.new(236)
	for i=0,30 do
		local q = rad(153+i*8)
		local x,z = math.cos(q),math.sin(q)
		local h = rng:NextNumber(46,103)
		local base = cf(245*x,-24,-70+245*z)
		solid(scene,"Colinas",vec(116,h+35,116),base,rgb(87,138,186),Enum.PartType.Ball)
		local close = cf(191*x,-11,-70+191*z)
		solid(scene,"Bosque",vec(74,h*.64,74),close,rgb(61,163,124),Enum.PartType.Ball)
	end
	-- Campanarios distantes en los huecos entre talleres.
	for i=0,6 do
		local a = rad(187+i*27.7)
		local height = 19+9*math.abs(math.sin(i*1.8))
		local at = cf(161*math.cos(a),0,-70+161*math.sin(a))*rot(0,-a,0)
		local roof = i%2==0 and colors.red or colors.roof
		solid(scene,"Campanario",vec(12,height,12),at*cf(0,height*.5,0),colors.plaster)
		for tier=0,4 do
			local w = 16-tier*3
			solid(scene,"Tejado",vec(w,2.15,w),at*cf(0,height+tier*2,0),roof)
		end
		solid(scene,"Remate",vec(1.7,4,1.7),at*cf(0,height+10.5,0),colors.gold)
		for _,z in {-3,0,3} do
			solid(scene,"Ventanal",vec(.25,6,1.7),at*cf(-6,height-5,z),colors.trim)
		end
	end
	lighting.ClockTime = 15.3
	lighting.Brightness = 2.4
	lighting.OutdoorAmbient = rgb(157,166,188)
	lighting.Ambient = rgb(109,118,149)
	for _,o in lighting:GetChildren() do
		if o:IsA("Atmosphere") then
			o.Density,o.Haze,o.Color = .28,1.15,rgb(198,228,255)
		elseif o:IsA("ColorCorrectionEffect") then
			o.Saturation,o.Contrast = .12,.055
		end
	end
end
task.spawn(village)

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
	disc(0,-70,.32,17.9,c.ink)
	disc(0,-70,.36,14.1,c.roof)
	disc(0,-70,.40,13.7,c.trim)
	for i=1,60 do
		local m = i%5==0
		local a = math.pi*i/30
		piece("Minutero",cf(0,.37,-70)*rot(0,a,0)*cf(0,0,16),m and .66 or .19,.08,m and 2.9 or 1.26,m and c.gold or c.snow)
	end
	for _,dir in {-1,1} do
		piece("Manecilla",cf(0,.46,-70)*rot(0,dir*1.06,0)*cf(0,0,6),1,.08,12,c.gold)
		for _,h in (dir == 1 and {1.5,12.5,19.8} or {}) do
			piece("Cornisa",cf(0,h,-70),8.7,.48,8.7,c.trim)
			piece("Filete",cf(0,h+.34,-70),8.45,.22,8.45,c.gold)
		end
		for _,angle in {0,math.pi/2} do
			local face = cf(0,0,-70)*rot(0,angle,0)
			for x=-1,1 do
				piece("Nicho",face*cf(x*1.95,7,dir*4.06),1.68,9,.23,c.ink)
				piece("Ventana",face*cf(x*1.95,7,dir*4.23),1.28,8.5,.21,c.glass)
				piece("Marco",face*cf(x*1.95,8.9,dir*4.4),1.42,.21,.13,c.trim)
			end
		end
		for _,x in {-1,1} do
			piece("Columna",cf(dir*3.64,7,-70+x*3.64),.8,11,.8,c.trim)
		end
	end
	-- Camino continuo hacia la primera zona.
	piece("Sendero",cf(0,.24,-19),15,.055,67,c.trim)
	for side=-1,1,2 do
		piece("Línea",cf(7.25*side,.3,-19),.25,.06,67,c.gold)
		for i=1,16 do
			piece("Adoquín",cf(8.37*side,.24,-53+4*i),1.85,.055,3.82,i%2==0 and c.plaster or c.snow)
		end
		for i=1,9 do
			piece("Flecha",cf(side*1.18,.3,-56+i*7.2)*rot(0,side*.48,0),2.95,.07,.57,c.tile)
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
	local accents = {[-80]=c.roof,[-40]=c.red,[40]=rgb(105,182,64),[80]=rgb(135,89,212),[115]=rgb(42,145,213)}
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
		local tones = {colors.roof, rgb(54,114,194),rgb(193,71,58),rgb(45,144,113),rgb(123,91,176),rgb(204,103,38)}
		local roof = tones[tonumber(plot.Name:match("%d+"))] or colors.roof
		for _,p in data.parts do
			local name,key,x,y,z,w,h,d,angle,kind,pitch = table.unpack(p)
			local tone = key == "roof" and roof or colors[key]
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
				Text=user and "Taller de "..user.DisplayName or (owner and "Taller" or "Taller libre"),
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
-- Mantener las acciones y el estado de Ui. Solo se ajustan los controles visuales.
local gui = player:WaitForChild("PlayerGui"):WaitForChild("BuildAWatchUI")
local left, top, rail = gui:WaitForChild("Izquierda"),gui:WaitForChild("Centro"),gui:WaitForChild("Botones")
local gold, aqua = rgb(255,195,76),rgb(84,226,212)
local navy,blue = rgb(14,31,55),rgb(34,69,99)
local white = rgb(255,255,255)
for _,card in {left.Dinero,left.Estado,top.Objetivo} do
	local money = card == left.Dinero
	card.BackgroundColor3,card.BackgroundTransparency = white,.035
	trim(card,15,money and gold or aqua)
	gradient(card,blue,navy)
	for _,label in card:GetChildren() do
		if label:IsA("TextLabel") then
			if label.LayoutOrder == 1 then
				label.Font = Enum.Font.GothamBold
				label.TextColor3 = money and gold or white
			else
				label.TextColor3 = rgb(203,230,242)
			end
		end
	end
end
local goal = top.Objetivo:FindFirstChildWhichIsA("TextLabel")
if goal then
	goal.TextSize = 15
	goal.TextColor3 = rgb(255,237,190)
end
local themes = {
	{rgb(64,186,255),rgb(25,96,186)}, {rgb(32,208,184),rgb(10,116,135)},
	{rgb(255,145,68),rgb(193,71,35)}, {rgb(177,113,255),rgb(100,54,187)},
	{rgb(84,210,110),rgb(27,127,86)}, {rgb(92,131,168),rgb(48,72,108)},
}
local keys = {"B","V","P","R","M","O"}
local grid = rail:FindFirstChildOfClass("UIListLayout")
grid.Padding = UDim.new(0,9)
local touch = game:GetService("UserInputService").TouchEnabled
if touch then
	grid:Destroy()
	make("UIGridLayout",rail,{
		CellSize=UDim2.fromOffset(98,80),CellPadding=UDim2.fromOffset(9,10),
		SortOrder=Enum.SortOrder.LayoutOrder,FillDirectionMaxCells=2,
	})
end
for _,item in rail:GetChildren() do
	if not item:IsA("TextButton") then continue end
	local i = item.LayoutOrder
	local theme = themes[i]
	item.BackgroundColor3,item.BackgroundTransparency = white,0
	item.Size = UDim2.fromOffset(156,48)
	item.Text = ""
	trim(item,14,theme[1]:Lerp(white,.42))
	gradient(item,theme[1],theme[2])
	local icon = item:FindFirstChild("Icono")
	if icon then
		icon.Position = UDim2.new(0,7,.5,0)
		icon.Size = UDim2.fromOffset(35,35)
		icon.ScaleType = Enum.ScaleType.Fit
	end
	local title = make("TextLabel",item,{
		BackgroundTransparency=1,Text=item.Name:sub(6),TextColor3=white,
		Font=Enum.Font.GothamBold,TextSize=15,TextXAlignment=Enum.TextXAlignment.Left,
		Size=UDim2.new(1,-44,1,0),Position=UDim2.fromOffset(44,0),
	})
	make("UIStroke",title,{Color=navy,Thickness=1.15,Transparency=.22})
	if touch then
		local padding = item:FindFirstChildOfClass("UIPadding")
		if padding then padding.PaddingRight = UDim.new(0,0) end
		if icon then
			icon.AnchorPoint = Vector2.new(.5,.5)
			icon.Size = UDim2.fromOffset(44,44)
			icon.Position = UDim2.fromScale(.5,.35)
		end
		title.TextXAlignment = Enum.TextXAlignment.Center
		title.Size = UDim2.fromScale(1,.33)
		title.TextSize = 16
		title.Position = UDim2.fromScale(0,.64)
	else
		local key = make("TextLabel",item,{
			Position=UDim2.new(1,-19,.5,0),AnchorPoint=Vector2.new(.5,.5),
			Size=UDim2.fromOffset(20,22),Font=Enum.Font.GothamBold,TextSize=12,
			Text=keys[i],TextColor3=white,BackgroundColor3=navy,BackgroundTransparency=.25,
		})
		make("UICorner",key,{CornerRadius=UDim.new(0,6)})
	end
end
local scale = gui:FindFirstChildOfClass("UIScale")
local function resize()
	local size = gui.AbsoluteSize
	local factor = scale and scale.Scale or 1
	local width, height = size.X/factor, size.Y/factor
	local compact = height < 600 or touch
	rail.Size = UDim2.fromOffset(touch and 206 or 156,0)
	rail.Position = UDim2.new(1,-15,compact and .43 or .5,0)
	local rs = rail:FindFirstChildOfClass("UIScale") or make("UIScale",rail,{})
	rs.Scale = math.clamp(height/500,.66,1)
	if touch then
		rail.AnchorPoint = Vector2.new(1,0)
		rail.Position = UDim2.new(1,-14,0,10)
		rs.Scale = math.clamp(height/456,.66,1)
		top.Parent = left
		top.LayoutOrder = 3
		top.Size = UDim2.fromOffset(260,0)
		if goal then goal.TextSize = 16 end
		return
	end
	local margin = math.max(272, (width-426)/2)
	local available = math.clamp(width-margin-190,180,426)
	top.AnchorPoint = Vector2.zero
	top.Position = UDim2.fromOffset(margin,10)
	top.Size = UDim2.fromOffset(available,0)
	local limit = top:FindFirstChildOfClass("UISizeConstraint")
	if limit then limit.MinSize=Vector2.zero end
end
gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(resize)
if scale then scale:GetPropertyChangedSignal("Scale"):Connect(resize) end
resize()

-- Los paneles vuelven a crear sus filas al cambiar el inventario.
local menu = gui:WaitForChild("Menu")
menu.BackgroundColor3 = white
gradient(menu,rgb(27,61,87),rgb(11,27,49))
trim(menu,18,gold)
local close = menu:WaitForChild("Cerrar")
close.BackgroundColor3 = rgb(212,64,67)
trim(close,10,rgb(255,148,116))
local title = menu:FindFirstChildWhichIsA("TextLabel")
if title then title.TextColor3 = rgb(255,222,144) end
local list = menu:FindFirstChildOfClass("ScrollingFrame")
if list then
	list.ScrollBarImageColor3 = aqua
	local function styleRow(row)
		if row:IsA("Frame") and row.BackgroundTransparency < 1 then
			row.BackgroundColor3 = rgb(39,70,95)
			trim(row,11,rgb(58,102,130))
		end
	end
	list.ChildAdded:Connect(styleRow)
	for _,row in list:GetChildren() do styleRow(row) end
end
local shade = make("Frame",gui,{
	Name="FondoMenu",Position=UDim2.fromScale(-.5,-.5),Size=UDim2.fromScale(2,2),BackgroundColor3=rgb(6,17,35),
	BackgroundTransparency=.46,BorderSizePixel=0,ZIndex=4,Active=false,Visible=menu.Visible,
})
menu:GetPropertyChangedSignal("Visible"):Connect(function()
	shade.Visible = menu.Visible
end)

-- ART-022. Visor local de la escena de Blender, independiente del mundo jugable.
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local Scene = {}

local function transform(row, i)
	return CFrame.new(table.unpack(row, i, i + 6))
end

local function sample(track, frame)
	local keys = track[2]
	local i = track.cursor or 1
	while i < #keys - 1 and keys[i+1][1] <= frame do
		i += 1
	end
	track.cursor = i
	local a, b = keys[i], keys[i+1]
	return a.cf:Lerp(b.cf, (frame - a[1]) / (b[1] - a[1]))
end

local function sign(world)
	-- Letras del cartel en la superficie frontal, visibles también en ViewportFrame.
	local glyphs = { "111100111001111", "010101111101101", "100100100100111",
		"111010010010111", "110101101101110", "010101111101101" }
	for i, glyph in glyphs do
		for j = 0, 14 do
			if glyph:sub(j+1, j+1) == "1" then
				local pixel = Instance.new("Part")
				pixel.Size = Vector3.new(.128, .128, .055)
				pixel.Anchored = true
				pixel.Color = Color3.fromRGB(255, 222, 140)
				pixel.CFrame = CFrame.new(4.8 + (i-3.5)*.52 + (j%3-1)*.125, 3.9 + (2-math.floor(j/3))*.125, -3.61)
				pixel.Parent = world
			end
		end
	end
end

function Scene.play(gui, skipped)
	local data = HttpService:JSONDecode(require(script.Parent.LegacyGeometry))
	local view = Instance.new("ViewportFrame")
	view.Name = "PlazaLegado"
	view.Size = UDim2.fromScale(1,1)
	view.BackgroundColor3 = Color3.fromRGB(130,194,221)
	view.Ambient = Color3.fromRGB(164,169,187)
	view.LightColor = Color3.fromRGB(255,239,210)
	view.LightDirection = Vector3.new(.45,-.8,-.6)
	view.ZIndex = 2
	local camera = Instance.new("Camera")
	camera.Parent = view
	view.CurrentCamera = camera
	local world = Instance.new("WorldModel")
	world.Parent = view
	local palette = {}
	for i, rgb in data.palette do
		palette[i] = Color3.fromRGB(table.unpack(rgb))
	end
	for i, track in data.tracks do
		for _, key in track[2] do
			key.cf = transform(key, 2)
		end
		if i > 1 then
			local model = Instance.new("Model")
			model.Name = track[1]
			model.Parent = world
			track.model = model
		end
	end
	local shapes = {C = Enum.PartType.Cylinder, S = Enum.PartType.Ball, B = Enum.PartType.Block}
	for _, row in data.parts do
		local part = Instance.new("Part")
		part.Anchored = true
		part.CanCollide = false
		part.TopSurface = Enum.SurfaceType.Smooth
		part.BottomSurface = Enum.SurfaceType.Smooth
		part.Shape = shapes[row[2]]
		part.Color = palette[row[3]]
		part.Size = Vector3.new(row[4], row[5], row[6])
		part.CFrame = transform(row, 7)
		part.Parent = row[1] == 0 and world or data.tracks[row[1]+1].model
	end
	sign(world)
	for _, track in data.tracks do
		if track.model then track.model.WorldPivot = CFrame.identity end
	end
	view.Parent = gui
	local frame = 1
	while gui.Parent and not skipped() do
		local size = view.AbsoluteSize
		local aspect = size.X / math.max(size.Y, 1)
		camera.FieldOfView = math.deg(2 * math.atan(.44 / math.clamp(aspect, .45, 16/9)))
		for i, track in data.tracks do
			local cf = sample(track, frame)
			if i == 1 then
				camera.CFrame = cf
			else
				local name = track[1]
				local hidden = (name == "Corona de Zafiro Real" and (frame < 53 or frame > 98))
					or (name:sub(1,4) == "Ruta" and frame < 122 + 3 * (tonumber(name:match("%d+$")) or 0))
				if name == "Corona de Zafiro Real" and not hidden then
					track.model:ScaleTo(math.clamp(math.min((frame-52)/15, (99-frame)/9), .08, 1))
				end
				if hidden then cf = CFrame.new(0,-100,0) end
				if track.previous ~= cf then track.model:PivotTo(cf) end
				track.previous = cf
			end
		end
		if frame >= data.last then break end
		frame = math.min(data.last, frame + RunService.RenderStepped:Wait() * data.fps)
	end
	-- Mantener el gesto y el cartel legibles antes de devolver el control.
	local untilTime = os.clock() + 1.6
	while gui.Parent and not skipped() and os.clock() < untilTime do
		RunService.RenderStepped:Wait()
	end
	view:Destroy()
end

return Scene

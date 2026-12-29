-- DEV-031. Historia, escena de Blender y recogida local del legado.
-- El servidor es el único que puede conceder la pieza.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")

local GameData = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("GameData"))
local AssetLibrary = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("AssetLibrary"))

local player = Players.LocalPlayer

local Intro = {}

local requestAction = nil -- función(acción, id) de la interfaz
local studio = game:GetService("RunService"):IsStudio()
local playing = false
local started = false
local piece = nil
local claimed = false
local spawnPending = false
local Kit = require(script.Parent.Kit)
local Context = game:GetService("ContextActionService")
local Prompts = game:GetService("ProximityPromptService")

local function getControls()
	local ok, controls = pcall(function()
		local module = player:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule", 10)
		return require(module):GetControls()
	end)
	if ok then
		return controls
	end
	return nil
end

local function getRoot()
	local character = player.Character or player.CharacterAdded:Wait()
	return character:WaitForChild("HumanoidRootPart", 10)
end

local function tween(instance, seconds, goal)
	local animation = TweenService:Create(instance, TweenInfo.new(seconds, Enum.EasingStyle.Sine), goal)
	animation:Play()
	return animation
end

-- Atajo accesible para el mismo ProximityPrompt, incluso si el objeto queda fuera de cámara.
local function bindPickup(prompt, target)
	local hud = player.PlayerGui:FindFirstChild("BuildAWatchUI")
	if not hud then return end
	local input = game:GetService("UserInputService")
	local button = Kit.button(hud,"Recoger legado",0,0,276,46,Kit.green)
	button.Name = "RecogerLegado"
	button.AnchorPoint = Vector2.new(.5,0)
	button.Position = UDim2.new(.5,0,0,8)
	button.ZIndex = 8
	local size = Kit.make("UIScale",button)
	local bar = Kit.frame(button,"Tiempo",0,40,0,4,Kit.gold,2)
	local holding = nil
	local progress = nil
	local function release()
		if not holding then return end
		holding = nil
		if prompt.Parent then prompt:InputHoldEnd() end
	end
	button.InputBegan:Connect(function(event)
		if not button.Active or holding or playing or not Prompts.Enabled then return end
		if event.UserInputType == Enum.UserInputType.Touch or event.UserInputType == Enum.UserInputType.MouseButton1 then
			holding = event
			prompt:InputHoldBegin()
		end
	end)
	local ended = input.InputEnded:Connect(function(event)
		if event == holding or (holding and event.UserInputType == Enum.UserInputType.MouseButton1
			and holding.UserInputType == event.UserInputType) then release() end
	end)
	prompt.PromptButtonHoldBegan:Connect(function()
		progress = tween(bar,prompt.HoldDuration,{Size=UDim2.new(1,0,0,4)})
	end)
	prompt.PromptButtonHoldEnded:Connect(function()
		if progress then progress:Cancel() end
		bar.Size=UDim2.fromOffset(0,4)
	end)
	target.Destroying:Once(function()
		ended:Disconnect()
		button:Destroy()
	end)
	task.spawn(function()
		while target.Parent and button.Parent do
			local root=player.Character and player.Character:FindFirstChild("HumanoidRootPart")
			local distance=root and (target.Position-root.Position).Magnitude or math.huge
			local near=distance<=prompt.MaxActivationDistance
			if not near or not hud.Enabled then release() end
			size.Scale=math.clamp(hud.AbsoluteSize.X/860,.55,1)
			Kit.enable(button,near)
			local key=input.TouchEnabled and "Mantén" or input.GamepadEnabled and "Mantén RB" or "Mantén F"
			button.Text=near and (key.." · Recoger legado") or "Vuelve a la plaza por tu legado"
			task.wait(.15)
		end
	end)
end

local function spawnPiece()
	if claimed or piece or spawnPending then return end
	spawnPending = true
	local map = Workspace:WaitForChild("Mapa", 10)
	local spawn = map and map:WaitForChild("Aparicion", 10)
	spawnPending = false
	if claimed or piece then return end
	if not spawn then
		task.delay(2, spawnPiece)
		return
	end
	local ahead = spawn.Position + Vector3.new(3, 1.6, -5)
	piece = Instance.new("Part")
	piece.Name = "PiezaDelLegado"
	piece.Shape = Enum.PartType.Ball
	piece.Size = Vector3.new(1.4, 1.4, 1.4)
	piece.Anchored = true
	piece.CanCollide = false
	piece.CanTouch = false
	piece.CanQuery = false
	piece.Material = Enum.Material.Neon
	piece.Color = GameData.RarityColors["Herencia"]
	piece.Position = ahead

	local light = Instance.new("PointLight")
	light.Range = 16
	light.Brightness = 3
	light.Color = piece.Color
	light.Parent = piece

	local prompt = Instance.new("ProximityPrompt")
	-- La caminadora del plot ya usa E cerca de la aparición.
	prompt.KeyboardKeyCode = Enum.KeyCode.F
	prompt.GamepadKeyCode = Enum.KeyCode.ButtonR1
	prompt.ActionText = "Recoger"
	prompt.ObjectText = "Pieza del legado"
	prompt.HoldDuration = 0.5
	prompt.MaxActivationDistance = 10
	prompt.RequiresLineOfSight = false
	prompt.Parent = piece
	prompt.Triggered:Connect(function()
		if not claimed and not playing and requestAction then
			requestAction("claimLegacy", "legacy")
		end
	end)

	piece.Parent = Workspace
	bindPickup(prompt,piece)
	-- Arte (DEV-014): modelo de la pieza si existe; va soldado para flotar y girar con ella
	AssetLibrary.dress(piece, "mdl_legado_espiral", { weld = true })
	local current = piece
	task.spawn(function()
		local base = current.Position
		local t = 0
		while current.Parent do
			t += 0.03
			current.CFrame = CFrame.new(base + Vector3.new(0, math.sin(t * 2) * 0.3, 0)) * CFrame.Angles(0, t * 1.5, 0)
			task.wait(0.03)
		end
	end)
end

-- ART-022: la previsualización de Studio nunca solicita ni acredita recompensas.
local function playStory(previewOnly)
	if playing then return end
	playing = true
	local gui = Instance.new("ScreenGui")
	gui.Name = "Introduccion"
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = 50
	gui.ResetOnSpawn = false

	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	local black = Kit.make("Frame",gui,{Name="Fondo",Size=Kit.fill,BorderSizePixel=0,
		BackgroundColor3=Kit.panel,Active=true})
	Kit.gradient(black,Color3.new(1,1,1),Color3.fromHex("252441"))
	local card = Kit.frame(black,"Historia",0,0,740,238)
	card.AnchorPoint=Vector2.new(.5,.5)
	card.Position=UDim2.fromScale(.5,.45)
	local scale=Kit.make("UIScale",card)
	local function resize()
		local size=gui.AbsoluteSize
		scale.Scale=math.clamp(math.min((size.X-44)/740,(size.Y-110)/238),.15,1.25)
	end
	gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(resize)
	Kit.image(card,"Blueprint",338,4,64)
	Kit.text(card,"EL LEGADO",170,76,400,25,18,Kit.gold)
	local text=Kit.text(card,"",20,107,700,84,28)
	text.Name="Relato"
	text.TextWrapped=true
	local marks={}
	local variant=require(game.ReplicatedStorage.Shared.Experiments)
	local story=variant.story and variant.lines or GameData.IntroStory
	local count=#story
	for i=1,count do
		marks[i]=Kit.frame(card,"Paso"..i,370-count*18+(i-1)*36,218,28,5,Kit.edge,3)
	end
	local skipped,advance=false,false
	local skip=Kit.button(gui,"Saltar",0,0,112,42,Kit.card,function() skipped=true end)
	skip.ZIndex=6
	skip.AnchorPoint=Vector2.new(1,1)
	skip.Position=UDim2.new(1,-32,1,-22)
	skip.TextColor3=Kit.gold
	local more=Kit.button(gui,"Continuar",0,0,124,42,Kit.blue,function() advance=true end)
	more.AnchorPoint=Vector2.new(1,1)
	more.Position=UDim2.new(1,-156,1,-22)
	more.ZIndex=6
	local pg=player:WaitForChild("PlayerGui")
	local hud=pg:FindFirstChild("BuildAWatchUI")
	local wasEnabled=hud and hud.Enabled
	local promptsEnabled=Prompts.Enabled
	local camera=Workspace.CurrentCamera
	local cameraType=camera.CameraType
	local originalFrame=camera.CFrame
	local flight=nil
	local controls=nil
	local function present()
		gui.Parent=pg
		resize()
		if hud then hud.Enabled=false end
		Prompts.Enabled=false
		Context:BindActionAtPriority("HistoriaLegado",function(_,phase,input)
			if phase==Enum.UserInputState.Begin then
				if input.KeyCode==Enum.KeyCode.ButtonB or input.KeyCode==Enum.KeyCode.F then
					skipped=true
				else
					advance=true
				end
			end
			return Enum.ContextActionResult.Sink
		end,false,Enum.ContextActionPriority.High.Value+10,Enum.KeyCode.ButtonB,Enum.KeyCode.F,
			Enum.KeyCode.Space,Enum.KeyCode.ButtonA,Enum.KeyCode.Return)
		controls=getControls()
		if controls then controls:Disable() end
		for i,line in (previewOnly and {} or story) do
			if skipped then break end
			advance=false
			marks[i].BackgroundColor3=Kit.gold
			more.Text=i==count and "Ver escena" or "Continuar"
			for j,mark in marks do
				tween(mark,.18,{BackgroundColor3=j<=i and Kit.gold or Kit.edge})
			end
			text.Text=line
			text.TextTransparency=1
			tween(text,.25,{TextTransparency=0})
			local untilTime=os.clock()+math.clamp((utf8.len(line) or #line)/16,3.7,6.5)
			repeat task.wait() until skipped or advance or os.clock()>=untilTime
		end
		more.Visible=false
		card.Visible=false
		local shown=false
		if not skipped and not script.Parent:GetAttribute("ReducirDetalle") then
			local ok,err=pcall(function()
				require(script.Parent.LegacyScene).play(gui,function() return skipped end)
			end)
			shown=ok
			if not ok then
				local view=gui:FindFirstChild("PlazaLegado")
				if view then view:Destroy() end
				warn("[Legado]",err)
			end
		end
		if skipped or shown or previewOnly then return end
		local root=getRoot()
		if not root or skipped then return end
		local focus=root.Position
		camera.CameraType=Enum.CameraType.Scriptable
		camera.CFrame=CFrame.lookAt(focus+Vector3.new(0,90,90),focus)
		tween(black,1.5,{BackgroundTransparency=1})
		flight=tween(camera,5,{CFrame=CFrame.lookAt(focus+Vector3.new(0,8,14),focus)})
		repeat task.wait() until skipped or flight.PlaybackState~=Enum.PlaybackState.Playing
	end
	local ok,err=pcall(present)
	if flight then flight:Cancel() end
	if camera.Parent then
		if flight then camera.CFrame=originalFrame end
		camera.CameraType=cameraType
	end
	Context:UnbindAction("HistoriaLegado")
	Prompts.Enabled=promptsEnabled
	if controls then pcall(function() controls:Enable() end) end
	if hud and hud.Parent then hud.Enabled=wasEnabled end
	gui:Destroy()
	playing=false
	if not ok then warn("[Legado]",err) end
end

-- API ------------------------------------------------------------------------

-- Ajustes → «Ver historia»: repite la cinemática (sin volver a dar la pieza).
function Intro.replay()
	task.spawn(playStory)
end

function Intro.init(request)
	requestAction = request
end

-- Llamado con cada estado del servidor.
function Intro.onState(state)
	claimed = state.introDone == true
	if claimed then
		if not started and studio and workspace:GetAttribute("PrevisualizarIntro") then
			started = true
			task.spawn(playStory, true)
		end
		if piece then
			piece:Destroy()
			piece = nil
		end
		return
	end
	if started then
		if not playing and not piece and not spawnPending then task.spawn(spawnPiece) end
		return
	end
	started = true
	task.spawn(function()
		playStory()
		spawnPiece()
	end)
end

return Intro

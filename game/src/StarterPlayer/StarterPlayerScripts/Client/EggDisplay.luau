-- Los expositores solo seleccionan. ActionService conserva la compra y la distancia.
local ReplicatedStorage=game:GetService("ReplicatedStorage")
local Shared=ReplicatedStorage:WaitForChild("Shared")
local D=require(Shared.GameData)
local V,C,R=Vector3.new,CFrame.new,CFrame.Angles
local tones={brass="E77F41",silver="81DFFF",gold="FFC521",cosmic="994AFF"}
local ink,gold,cream="11254E","FFCD42","FFF4CF"
local function egg(base,id,index,selectEgg)
	local model=Instance.new("Model")
	model.Name="Huevo_"..id
	local at=base.CFrame*C((2.5-index)*4.6,-base.Position.Y,-10)
	local tone=tones[id]
	local function part(name,pose,size,col,shape)
		local p=Instance.new("Part")
		p.Name=name p.Size=size p.Color=Color3.fromHex(col)
		p.CFrame=at*pose p.Material=Enum.Material.SmoothPlastic
		p.Anchored=true p.CastShadow=false
		p.CanTouch=false p.CanQuery=false p.CanCollide=false
		p.Shape=shape or Enum.PartType.Block
		p.Parent=model
		return p
	end
	local function round(y,width,h,color)
		return part("Base",C(0,y,0)*R(0,0,math.pi/2),V(h,width,width),color,Enum.PartType.Cylinder)
	end
	local function jewel(name,x,y,z,w,h,d,color)
		local p=part(name,C(x,y,z),V(w,h,d),color)
		local m=Instance.new("SpecialMesh")
		m.MeshType=Enum.MeshType.Sphere m.Parent=p
		return p
	end
	round(.45,4,.48,ink)
	round(.74,3.9,.14,gold)
	round(1.1,3.46,.63,tone)
	round(1.49,3.75,.2,ink)
	round(1.63,3.48,.12,gold)
	local shell=jewel("Esmalte",0,3.35,0,3.12,3.51,3.12,tone)
	jewel("Corona",0,4.1,0,2.83,3.14,2.83,tone)
	round(3.5,3.22,.42,ink)
	round(3.5,3.25,.17,gold)
	for i=1,index do
		part("Gema",C((i-(index+1)/2)*.41,4.65,-1.27)*R(0,0,math.pi/4),V(.26,.26,.17),cream)
	end
	local function dial(z,w,c)
		part("Esfera",C(0,3.5,z)*R(0,math.pi/2,0),V(.13,w,w),c,Enum.PartType.Cylinder)
	end
	dial(-1.57,1.6,ink) dial(-1.66,1.41,gold) dial(-1.74,1.19,cream)
	for _,s in {-1,1} do
		part("Aguja",C(0,3.5,-1.83)*R(0,0,s*.9)*C(0,.22,0),V(.095,.51,.08),ink)
		jewel("Brillo",s*.87,4.24,-1.1,.21,.31,.16,cream)
	end
	dial(-1.87,.19,"FF3856")
	local item=D.Eggs[id]
	local prompt=Instance.new("ProximityPrompt")
	prompt.Name="VerHuevo"
	prompt.KeyboardKeyCode=Enum.KeyCode.F
	prompt.GamepadKeyCode=Enum.KeyCode.ButtonX
	prompt.MaxActivationDistance=6.5
	prompt.RequiresLineOfSight=false
	prompt.ObjectText=item.name
	prompt.ActionText=item.cost and "Ver compra · "..item.cost or "Ver en tienda"
	prompt.Triggered:Connect(function() selectEgg(id) end)
	prompt.Parent=shell
	local plaque=part("Placa",C(0,1.13,-2.06),V(4.08,1.16,.15),ink)
	local face=Instance.new("SurfaceGui")
	face.CanvasSize=Vector2.new(512,144) face.LightInfluence=0 face.MaxDistance=50 face.Parent=plaque
	local label=Instance.new("TextLabel")
	label.Position=UDim2.fromScale(.04,.04) label.Size=UDim2.fromScale(.92,.92) label.BackgroundTransparency=1
	label.TextColor3=Color3.fromHex(cream) label.Font=Enum.Font.GothamBold label.TextScaled=true
	label.Text=item.name.."\n"..(item.cost and item.cost.." monedas" or "Robux")
	label.Parent=face
	model.Parent=base
end
return function(base,open)
	for i,id in D.EggOrder do
		if not base:FindFirstChild("Huevo_"..id) then egg(base,id,i,open) end
	end
end

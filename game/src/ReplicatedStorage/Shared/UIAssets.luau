-- UI-010. Sustituir un 0 por un ID aprobado reemplaza solo esa textura.
local Config = require(script.Parent.Config)
local Assets = {
	SupremePet="rbxassetid://0",GoldCapsule="rbxassetid://0",CosmicCapsule="rbxassetid://0",
	ChronoPhoenix="rbxassetid://0",QuartzTitan="rbxassetid://0",TimeLord="rbxassetid://0",
	SpeedDial="rbxassetid://0",PartsCrate="rbxassetid://0",WheelDisc="rbxassetid://0",
	Automatic="rbxassetid://0",Quartz="rbxassetid://0",Mechanical="rbxassetid://0",
	Compass="rbxassetid://0",Bezel="rbxassetid://0",Pointer="rbxassetid://0",
}
local sources={}
for _,data in {require(script.Parent.UIDockArt),require(script.Parent.UICardArt),
	require(script.Parent.UIFaceArt),require(script.Parent.UIWheelArt),require(script.Parent.UICompassArt),require(script.Parent.UICaliberArt)} do
	for name,row in data do sources[name]=row end
end
local fallback={Mouse="premios",Cat="premios",Fox="premios",Hawk="premios",Dragon="premios",
	Case="carga",Movement="ajustes",Dial="ruleta",Hands="velocidad",Backpack="mochila",Bolt="velocidad",Gift="premios",Wheel="ruleta",Robux="robux",Settings="ajustes",
	PartsCrate="carga",Star="premios",Blueprint="ruleta",SpeedDial="velocidad",Coin="monedas",
	SupremePet="premios",GoldCapsule="premios",CosmicCapsule="premios",TimeLord="ruleta",QuartzTitan="carga",ChronoPhoenix="velocidad"}
local cache={}
function Assets.register(rows)
	for key,row in rows do sources[key]=row cache[key]=nil end
end
local function load(row)
	local size=Vector2.new(row[1],row[2])
	local bytes=game:GetService("EncodingService"):Base64Decode(buffer.fromstring(row[3]))
	local pixels=buffer.create(row[1]*row[2]*4)
	for i=0,row[1]*row[2]-1 do
		local v=buffer.readu16(bytes,i*2)
		if v~=0 then
			local j=i*4
			if row[4] then
				for channel=0,3 do
					buffer.writeu8(pixels,j+channel,bit32.extract(v,12-channel*4,4)*17)
				end
				continue
			end
			buffer.writeu8(pixels,j,bit32.rshift(v,10)*8+4)
			buffer.writeu8(pixels,j+1,bit32.band(bit32.rshift(v,5),31)*8+4)
			buffer.writeu8(pixels,j+2,bit32.band(v,31)*8+4)
			buffer.writeu8(pixels,j+3,255)
		end
	end
	local image=game:GetService("AssetService"):CreateEditableImage({Size=size})
	if not image then return false end
	image:WritePixelsBuffer(Vector2.zero,size,pixels)
	return image
end
function Assets.apply(node,key)
	local id=Assets[key]
	if id and id~="rbxassetid://0" then node.Image=id return true end
	if sources[key] and cache[key]==nil then
		local ok,result=pcall(load,sources[key])
		cache[key]=ok and result or false
	end
	if cache[key] then node.ImageContent=Content.fromObject(cache[key]) return true end
	local asset=Config.ICON_IDS[fallback[key] or key]
	if asset and asset>0 then node.Image="rbxassetid://"..asset return true end
	return false
end
function Assets.icon(parent,key,pos,size,button)
	local node=Instance.new(button and "ImageButton" or "ImageLabel")
	node.Name=key
	node.Position,node.Size=pos,size
	node.BackgroundTransparency=1
	node.ScaleType=Enum.ScaleType.Fit
	node:SetAttribute("Loaded",Assets.apply(node,key))
	node.Parent=parent
	return node
end
return Assets

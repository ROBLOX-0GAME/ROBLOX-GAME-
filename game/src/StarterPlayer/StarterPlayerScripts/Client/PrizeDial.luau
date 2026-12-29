-- Esfera compartida entre el acceso y la ventana. El ángulo cero apunta al norte.
local ReplicatedStorage=game:GetService("ReplicatedStorage")
local Shared=ReplicatedStorage:WaitForChild("Shared")
local Kinds=require(Shared.GameData).SpinPrizes
local colors={"02B4FF","9A57FF","FF8936","0BD3AB","4684FF","FF427F","F2B317"}
local Dial={}
local image
local function draw()
	local size=384
	local pixels=buffer.create(size*size*4)
	local tau=math.pi*2
	local palette={}
	for i,c in colors do palette[i]=Color3.fromHex(c) end
	local gold,navy,cream=Color3.fromHex("FFC42D"),Color3.fromHex("132654"),Color3.fromHex("FFF4B4")
	for y=0,size-1 do
		local dy=y-191.5
		for x=0,size-1 do
			local dx=x-191.5
			local r=math.sqrt(dx*dx+dy*dy)/192
			if r>=1 then continue end
			local a=math.atan2(dx,-dy)/tau%1
			local segment=(a*#Kinds+.5)%#Kinds
			local c=palette[math.floor(segment)%#palette+1]
			local light=1.06-.18*r-.0006*dy
			if r>.975 then c=navy
			elseif r>.89 then
				c=(r>.954 or r<.907) and gold or navy
				local t=(a*42+.5)%1-.5
				if (r-.93)^2+(t*.14)^2<.00023 then c=cream light=1.2 end
			elseif r>.872 then c=cream
			elseif r<.215 then c=r<.18 and navy or gold
			elseif math.min(segment%1,1-segment%1)*r<.009 then c=navy
			elseif r<.29 then light*=.78 end
			local off=4*(y*size+x)
			buffer.writeu8(pixels,off,math.min(255,c.R*255*light))
			buffer.writeu8(pixels,off+1,math.min(255,c.G*255*light))
			buffer.writeu8(pixels,off+2,math.min(255,c.B*255*light))
			buffer.writeu8(pixels,off+3,255)
		end
	end
	local obj=game:GetService("AssetService"):CreateEditableImage({Size=Vector2.new(size,size)})
	if obj then obj:WritePixelsBuffer(Vector2.zero,obj.Size,pixels) end
	return obj
end
function Dial.apply(label)
	if image==nil then
		local ok,value=pcall(draw)
		image=ok and value or false
	end
	if image then label.ImageContent=Content.fromObject(image) end
	return not not image
end
return Dial

-- UI-010. Medidas en el lienzo de diseño. ModalController escala el conjunto.
local ReplicatedStorage=game:GetService("ReplicatedStorage")
local Assets=require(ReplicatedStorage.Shared.UIAssets)
local K={}
K.icon=Assets.icon
K.at=UDim2.fromOffset
K.fill=UDim2.fromScale(1,1)
local hex=Color3.fromHex
K.ink=hex("0C192A")
K.panel=hex("132941")
K.card=hex("213952")
K.edge=hex("43617C")
K.blue=hex("206597")
K.gold=hex("FFCF70")
K.brass=hex("AB8143")
K.teal=hex("56E5E7")
K.white=hex("F4F7FF")
K.muted=hex("B5C9DE")
K.green=hex("16795D")
K.red=hex("B73944")
function K.make(kind,parent,props)
	local v=Instance.new(kind)
	for k,x in props or {} do v[k]=x end
	v.Parent=parent
	return v
end
function K.trim(v,r,color)
	K.make("UICorner",v,{CornerRadius=UDim.new(0,r or 10)})
	if color then
		K.make("UIStroke",v,{Color=color,Thickness=1.5,ApplyStrokeMode=Enum.ApplyStrokeMode.Border})
	end
	return v
end
function K.gradient(v,top,bottom)
	return K.make("UIGradient",v,{Color=ColorSequence.new(top,bottom),Rotation=90})
end
function K.frame(p,n,x,y,w,h,c,r,edge)
	local v=K.make("Frame",p,{Name=n,Position=K.at(x,y),Size=K.at(w,h),BorderSizePixel=0,
		BackgroundColor3=c or K.ink,BackgroundTransparency=c and 0 or 1})
	if r then K.trim(v,r,edge) end
	return v
end
function K.text(p,t,x,y,w,h,fontSize,color,left)
	local v=K.make("TextLabel",p,{Name="Texto",Text=t,Position=K.at(x,y),Size=K.at(w,h),
		TextColor3=color or K.white,BackgroundTransparency=1,Font=Enum.Font.GothamBold,
		TextScaled=true,TextXAlignment=left and Enum.TextXAlignment.Left or Enum.TextXAlignment.Center})
	K.make("UITextSizeConstraint",v,{MaxTextSize=fontSize,MinTextSize=5})
	return v
end
function K.button(p,t,x,y,w,h,color,cb)
	local v=K.make("TextButton",p,{Name=t,Text=t,Position=K.at(x,y),Size=K.at(w,h),TextScaled=true,
		TextColor3=K.white,Font=Enum.Font.GothamBold,BackgroundColor3=color or K.blue,AutoButtonColor=true})
	K.trim(v,9,K.edge)
	K.make("UITextSizeConstraint",v,{MaxTextSize=17,MinTextSize=6})
	K.make("UIPadding",v,{PaddingLeft=UDim.new(0,6),PaddingRight=UDim.new(0,6)})
	if cb then v.Activated:Connect(function() if v.Active then cb() end end) end
	return v
end
function K.enable(b,on,c)
	b.Active,b.Selectable=on,on
	b.BackgroundColor3=on and (c or K.green) or K.card
	b.TextColor3=on and K.white or K.muted
end
function K.image(p,key,x,y,size)
	return K.icon(p,key,K.at(x,y),K.at(size,size))
end
function K.grid(p,w,h,gap)
	return K.make("UIGridLayout",p,{CellSize=K.at(w,h),CellPadding=K.at(gap,gap),SortOrder=Enum.SortOrder.LayoutOrder})
end
function K.scroll(p,x,y,w,h)
	return K.make("ScrollingFrame",p,{Name="Contenido",Position=K.at(x,y),Size=K.at(w,h),
		BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=5,ScrollBarImageColor3=K.brass,
		ScrollingDirection=Enum.ScrollingDirection.Y,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y})
end
function K.clear(p)
	for _,v in p:GetChildren() do if v:IsA("GuiObject") then v:Destroy() end end
end
function K.tabs(p,names,x,y,w,cb)
	local buttons={}
	local function choose(index)
		for i,b in buttons do
			b.TextColor3=i==index and K.gold or K.muted
			b.BackgroundColor3=i==index and Color3.fromHex("52402D") or K.card
			b.UIStroke.Color=i==index and K.brass or K.edge
		end
		cb(index)
	end
	local width=(w-8*(#names-1))/#names
	for i,name in names do
		buttons[i]=K.button(p,name,x+(i-1)*(width+8),y,width,36,K.card,function() choose(i) end)
	end
	return choose
end
return K

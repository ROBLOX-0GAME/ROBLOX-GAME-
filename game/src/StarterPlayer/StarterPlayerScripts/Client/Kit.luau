-- UI-010. Medidas en el lienzo de diseño. ModalController escala el conjunto.
local ReplicatedStorage=game:GetService("ReplicatedStorage")
local Assets=require(ReplicatedStorage.Shared.UIAssets)
Assets.register(require(script.Parent.InterfazArt))
Assets.register(require(script.Parent.ForgeIconsA))
Assets.register(require(script.Parent.ForgeIconsB))
Assets.register(require(script.Parent.ForgeIconsC))
local K={}
K.icon=Assets.icon
K.at=UDim2.fromOffset
K.fill=UDim2.fromScale(1,1)
local hex=Color3.fromHex
K.ink=hex("142249")
K.panel=hex("173567")
K.card=hex("264B81")
K.edge=hex("578BBC")
K.blue=hex("135CDF")
K.gold=hex("FFDE24")
K.brass=hex("FFB71B")
K.teal=hex("13FAD0")
K.white=hex("F4F7FF")
K.muted=hex("B5C9DE")
K.green=hex("048858")
K.red=hex("E52449")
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
	K.trim(v,10,K.ink)
	K.gradient(v,Color3.new(1,1,1),hex("CEDEF8"))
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
local shells={brass="E77F41",silver="81DFFF",gold="FFC521",cosmic="994AFF"}
function K.egg(parent,id,x,y,size)
	local wrap=K.frame(parent,"Huevo",x,y,size,size)
	K.make("UIScale",wrap,{Scale=size/64})
	local shell=K.frame(wrap,"Esmalte",7,3,50,58,hex(shells[id]),25,K.ink)
	K.gradient(shell,K.white,hex("B794C8"))
	K.frame(wrap,"Cinturon",6,29,52,9,K.brass,4,K.ink)
	K.frame(wrap,"Brillo",17,11,9,6,K.white,4)
	K.frame(wrap,"Esfera",18,20,28,28,K.white,14,K.ink)
	K.frame(wrap,"Hora",24,29,10,3,K.ink,1).Rotation=37
	K.frame(wrap,"Minuto",30,29,11,3,K.ink,1).Rotation=-37
	K.frame(wrap,"Eje",29,31,6,6,K.red,3)
	return wrap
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
			b.BackgroundColor3=i==index and Color3.fromHex("194BC1") or K.card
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

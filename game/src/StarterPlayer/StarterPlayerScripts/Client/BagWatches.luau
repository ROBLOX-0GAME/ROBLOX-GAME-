-- ART-036. Una selección local. El servidor sigue aplicando la proximidad de tienda.
local ReplicatedStorage=game:GetService("ReplicatedStorage")
local Shared=ReplicatedStorage:WaitForChild("Shared")
local I=require(Shared.InterfaceLogic)
local D=require(Shared.GameData)
local L=require(Shared.PlayerLogic)
local G=require(Shared.Gameplay)
local K=require(script.Parent.Kit)
local Gui=game:GetService("GuiService")
local Input=game:GetService("UserInputService")
local Watches={}
local paper=Color3.fromHex("F4FAFF")
local blue=Color3.fromHex("D6ECFF")
local dark=Color3.fromHex("254473")

function Watches.new(ctx,box)
	local root=K.frame(box,"Coleccion",15,113,820,310,paper,12)
	local query=K.make("TextBox",root,{Name="Buscar",Position=K.at(12,10),Size=K.at(298,42),
		PlaceholderText="Buscar un reloj…",PlaceholderColor3=dark,Text="",ClearTextOnFocus=false,
		BackgroundColor3=blue,TextColor3=K.ink,TextSize=18,Font=Enum.Font.GothamMedium})
	K.trim(query,10,K.edge)
	local grid=K.scroll(root,10,62,536,240)
	local layout=K.grid(grid,167,110,8)
	local panel=K.frame(root,"Ficha",550,7,262,296,blue,12,K.edge)
	local empty=K.frame(root,"Vacio",12,62,796,236)
	local hint=K.text(empty,"",14,30,766,70,23,dark)
	local byValue,selected,confirm,busy,detail=false,nil,nil,false,false
	local state,back,order,render
	local cards={}
	local confirmAt=0
	local function narrow() return ctx.gui.AbsoluteSize.X<900 or Input.TouchEnabled end
	local function clear()
		confirm=nil
		detail=false
		if query.Text~="" then query.Text="" else render() end
	end
	local restart=K.button(empty,"Limpiar búsqueda",241,128,310,54,K.blue,clear)
	local function showPanel()
		K.clear(panel)
		local small=narrow()
		local info=selected and L.watchInfo(selected)
		local valid=info and (state.watches[selected] or 0)>0
		local show=valid and (not small or detail)
		panel.Visible=not not show
		grid.Visible=not (small and show)
		query.Visible=grid.Visible
		order.Visible=grid.Visible and not empty.Visible
		query.Size=K.at((small or empty.Visible) and 554 or 298,42)
		order.Position=K.at(small and 584 or 320,9)
		if not show then return end
		local width=small and 804 or 262
		panel.Position=K.at(small and 8 or 550,7)
		panel.Size=K.at(width,296)
		local x=small and 220 or 9
		local w=width-x-9
		local recipe=state.recipes[selected]
		local key=selected
		local title=K.text(panel,info.watch.name,x,8,w,49,small and 26 or 19,K.ink)
		title.TextWrapped=true
		K.text(panel,info.rarityName.." · "..info.watch.caliber.." · ×"..state.watches[key],x,58,w,26,16,dark)
		K.text(panel,"Venta  "..ctx.fmt(G.saleQuote(info.sell,1,state.coinMultiplier)),x,86,w,30,20,K.blue)
		local caption="Exhíbelo para generar monedas o véndelo en la Tienda."
		if info.foreign>0 then caption=info.foreign.."/4 piezas ajenas · "..caption end
		if confirm and (not recipe or recipe~=confirm) then confirm=nil end
		if confirm then
			local names={}
			for _,part in string.split(recipe,",") do
				local v=L.pieceInfo(part)
				if not v then confirm=nil recipe=nil break end
				table.insert(names,v.className.." "..v.rarityName)
			end
			caption=not recipe and "Receta no disponible." or "Consumes 1 reloj. Recuperas "..table.concat(names,", ")..(info.watch.needsLegacy and " y herencia." or ".")
		end
		local desc=K.text(panel,caption,x,116,w,65,small and 20 or 15,dark)
		desc.TextWrapped=true
		if small then
			K.image(panel,"Clock",42,36,132)
			back=K.button(panel,"Volver a la lista",9,209,199,60,K.blue,function()
				detail=false confirm=nil showPanel()
				if Input.GamepadEnabled and cards[key] then Gui.SelectedObject=cards[key] end
			end)
		end
		local primary=K.button(panel,confirm and "Cancelar" or "Ir a la tienda",x,187,w,45,K.green,function()
			if busy then return end
			if confirm then confirm=nil showPanel() else ctx.seller() end
		end)
		local secondary=K.button(panel,not recipe and "Sin receta" or confirm and "Confirmar desmontaje" or "Desmontar",x,239,w,45,K.red,function()
			if busy or not recipe or selected~=key or state.recipes[key]~=recipe then return end
			if not confirm then confirm=recipe confirmAt=os.clock()+.45 showPanel() return end
			if os.clock()<confirmAt then return end
			if confirm~=recipe or state.freeSpace<4 then return end
			busy=true confirm=nil showPanel()
			local ok=pcall(ctx.request,"dismantle",D.WatchIndex[info.id]..":"..recipe)
			busy=false
			if not ok then ctx.toast("No se recibió respuesta.","error") end
			if root.Visible then showPanel() end
		end)
		if recipe and state.freeSpace<4 then secondary.Text="Necesitas 4 espacios" end
		if busy then secondary.Text="Esperando respuesta…" end
		K.enable(secondary,recipe~=nil and not busy and state.freeSpace>=4,K.red)
		K.enable(primary,not busy,K.green)
		if Input.GamepadEnabled and detail and not busy then Gui.SelectedObject=primary end
	end
	render=function()
		if not state then return end
		local saved=grid.CanvasPosition
		local small=narrow()
		grid.Size=K.at(small and 800 or 536,240)
		layout.CellSize=K.at(small and 390 or 167,110)
		layout.FillDirectionMaxCells=small and 2 or 3
		K.clear(grid)
		cards={}
		local rows=I.searchWatches(state.watches,query.Text,byValue,L.watchInfo)
		local current=selected
		selected=nil
		for _,row in rows do if row.key==current then selected=current end end
		if not selected then selected=rows[1] and rows[1].key detail=false confirm=nil end
		if confirm and (not selected or state.recipes[selected]~=confirm) then confirm=nil end
		empty.Visible=#rows==0
		hint.Text=query.Text~="" and "No hay resultados para esta búsqueda." or
			(next(state.museum or {}) and "Retira un reloj de una vitrina de tu taller." or "Busca piezas en las casas y arma tu primer reloj en el taller.")
		restart.Visible=query.Text~=""
		for i,row in rows do
			local key,info=row.key,row.info
			local width=layout.CellSize.X.Offset
			local b=K.button(grid,"",0,0,width,110,blue,function()
				if busy then return end
				selected=key confirm=nil detail=true
				for id,card in cards do
					card.UIStroke.Color=id==key and K.brass or K.edge
					card.Marca.Visible=id==key
				end
				showPanel()
			end)
			b.Name="Reloj_"..key
			b.LayoutOrder=i
			cards[key]=b
			b.UIStroke.Color=selected==key and K.brass or K.edge
			b.UIStroke.Thickness=2
			local mark=K.text(b,"✓",width-42,1,25,24,21,K.blue)
			mark.Name="Marca" mark.Visible=selected==key
			K.image(b,"Clock",small and 6 or 53,4,small and 88 or 44)
			local x=small and 100 or 1
			local w=width-x-14
			local title=K.text(b,info.watch.name,x,small and 18 or 48,w,small and 40 or 32,small and 21 or 14,K.ink)
			title.TextWrapped=true
			K.text(b,info.rarityName.." · "..ctx.fmt(G.saleQuote(info.sell,1,state.coinMultiplier)),x,small and 59 or 81,w,23,small and 18 or 14,dark)
		end
		showPanel()
		grid.CanvasPosition=saved
	end
	order=K.button(root,"Orden · Nombre",320,9,208,43,K.blue,function()
		byValue=not byValue
		order.Text=byValue and "Orden · Valor" or "Orden · Nombre"
		render()
	end)
	local function changed()
		confirm=nil detail=false
		grid.CanvasPosition=Vector2.zero
		render()
	end
	query:GetPropertyChangedSignal("Text"):Connect(changed)
	ctx.gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(render)
	return function(s,active)
		root.Visible=active
		if not active then confirm=nil detail=false return end
		state=s
		render()
	end
end
return Watches

-- DEV-036. Selección local en orden de montaje. Solo craft consume la receta.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Config = require(Shared.Config)
local GuiService = game:GetService("GuiService")
local D = require(Shared.GameData)
local L = require(Shared.PlayerLogic)
local G = require(Shared.Gameplay)
local K = require(script.Parent.Kit)
local Workshop = {}
local art = {"Case","Movement","Dial","Hands"}
local calibers = {["Mecánico"]="Mechanical",["Automático"]="Automatic",Cuarzo="Quartz"}
local modes = {"Por reloj","Rareza ↑","Rareza ↓"}

local function warning(count)
	if count == #art then
		return string.format("Genérico · Conserva el %d%% del valor a su rareza final.",Config.FOREIGN_GENERIC_FACTOR*100)
	end
	return string.format("Por pieza ajena, −1 nivel de rareza y −%d%% de valor.",Config.FOREIGN_PIECE_PENALTY*100)
end

local function options(pieces,slot,id,mode)
	local list = {}
	for key,count in pieces do
		local info = L.pieceInfo(key)
		if info and info.classIndex == slot and count > 0 then
			info.count = count
			table.insert(list,info)
		end
	end
	table.sort(list,function(a,b)
		if mode == 1 then
			local mine,other = a.watchId==id,b.watchId==id
			if mine ~= other then return mine end
			if a.watchId ~= b.watchId then return D.WatchIndex[a.watchId] < D.WatchIndex[b.watchId] end
		end
		if a.rarity == b.rarity then return a.key < b.key end
		if mode == 2 then return a.rarity < b.rarity end
		return a.rarity > b.rarity
	end)
	return list
end

function Workshop.new(ctx)
	local self = {}
	local box = ctx.modals:window("workshop","Mesa de armado","Movement",820,504)
	local capacity = K.text(box,"",546,10,206,35,16,K.muted)
	local index, slots, mode = 1, {}, 1
	local state, prepared, pending, signature
	local function redraw()
		local focus=GuiService.SelectedObject
		signature = nil
		self:update(state)
		if focus and box.Visible and (not focus.Parent or not focus.Selectable) then
			local nextButton=box.Contenido:FindFirstChild("Pieza1")
			GuiService.SelectedObject=box.Contenido.Visible and nextButton or
				(box.Accion.Selectable and box.Accion or box["Quitar última"].Selectable and box["Quitar última"] or box.Siguiente)
		end
	end
	local function step(dir)
		if pending then return end
		index = (index-1+dir)%#D.WatchOrder+1
		slots = {}
		redraw()
	end
	K.button(box,"Ant.",17,71,66,49,K.blue,function() step(-1) end).Name="Anterior"
	K.button(box,"Sig.",737,71,66,49,K.blue,function() step(1) end).Name="Siguiente"
	local target = K.text(box,"",98,64,330,32,21,K.gold,true)
	local subtitle = K.text(box,"",98,97,330,24,15,K.muted,true)
	local icons = {}
	for name,key in calibers do icons[name]=K.image(box,key,447,61,64) end
	local caliber = K.text(box,"",521,69,206,48,18,K.teal,true)
	local progress = K.frame(box,"Progreso",18,126,784,4,K.edge)
	local fill = K.frame(progress,"Montaje",0,0,0,4,K.teal)
	local rack = K.frame(box,"Marcos",18,134,786,116)
	K.grid(rack,189,116,10)
	local frames = {}
	for i,class in D.PieceClasses do
		local card = K.frame(rack,"Marco"..i,0,0,189,116,K.card,10,K.edge)
		card.LayoutOrder=i
		K.image(card,art[i],7,6,51)
		K.text(card,i.." · "..class.name,61,9,118,44,16,K.white,true)
		frames[i] = {
			card=card,
			watch=K.text(card,"",7,57,175,26,15,K.white),
			grade=K.text(card,"",7,84,175,24,14,K.muted),
		}
	end

	local title = K.text(box,"",18,257,579,33,17,K.teal,true)
	local sort = K.button(box,modes[mode],606,257,196,33,K.blue,function()
		mode = mode%#modes+1
		redraw()
	end)
	local tray = K.scroll(box,18,298,786,104)
	K.grid(tray,252,48,7)
	local empty = K.text(box,"",18,300,784,98,18,K.muted)
	local result = K.frame(box,"Resultado",18,298,784,104,K.card,10,K.brass)
	local outcome = K.text(result,"",15,5,754,38,19,K.gold)
	K.image(result,"Coin",15,52,37)
	local sale = K.text(result,"",57,49,224,42,17,K.gold,true)
	local income = K.text(result,"",280,49,260,42,17,K.teal)
	local luck = K.text(result,"",548,49,224,42,17,K.white)
	local note = K.text(box,"",18,407,784,31,15,K.gold,true)
	local undo = K.button(box,"Quitar última",18,443,188,45,K.blue,function()
		if not pending then table.remove(slots) redraw() end
	end)
	local clear = K.button(box,"Vaciar",218,443,146,45,K.red,function()
		if not pending then slots={} redraw() end
	end)
	local action
	action = K.button(box,"Completar marcos",376,443,426,45,K.green,function()
		if pending then return end
		if #slots < #art then
			if prepared then slots=prepared redraw() end
			return
		end
		pending=true
		K.enable(action,false)
		local answer=ctx.request("craft",index..":"..table.concat(slots,","))
		pending=false
		if answer and answer.ok then
			slots={}
			index=G.suggestTarget(state)
		end
		redraw()
	end)
	action.Name="Accion"
	function self:prepare(s)
		if #slots==0 then index=G.suggestTarget(s) end
		signature=nil
	end

	function self:update(s)
		state=s
		for _,key in slots do
			if (s.pieces[key] or 0)<1 then slots={} signature=nil break end
		end
		local id=D.WatchOrder[index]
		local watch=D.Watches[id]
		capacity.Text="Mochila   "..s.partCount.."/"..s.capacity
		target.Text=watch.name
		subtitle.Text=index.."/"..#D.WatchOrder.."   ·   "..(watch.zone and "Exclusivo de zona "..watch.zone or "General")
		for name,icon in icons do icon.Visible=name==watch.caliber end
		caliber.Text=watch.caliber
		local nextSlot=#slots+1
		local foreign=0
		for i,f in frames do
			local piece=slots[i] and L.pieceInfo(slots[i])
			local mixed=piece and piece.watchId~=id
			if mixed then foreign+=1 end
			f.card.UIStroke.Color=mixed and K.gold or piece and K.teal or i==nextSlot and K.gold or K.edge
			f.card.BackgroundColor3=piece and K.card or K.ink
			f.watch.Text=piece and piece.watch.name or i==nextSlot and "Elige una pieza" or "—"
			f.grade.Text=piece and (mixed and "Ajena · " or "")..piece.rarityName or ""
			f.grade.TextColor3=piece and D.Rarities[piece.rarity].color:Lerp(K.white,.32) or K.muted
		end
		fill.Size=UDim2.fromScale(#slots/#art,1)
		local complete=nextSlot>#art
		result.Visible=complete
		tray.Visible=not complete
		sort.Visible=not complete
		empty.Visible=false
		K.enable(clear,#slots>0 and not pending,K.red)
		K.enable(undo,#slots>0 and not pending,K.blue)
		local penalty=warning(foreign)
		if complete then
			local preview=L.assemblePreview(id,slots)
			local legacy=watch.needsLegacy
			local allowed=not legacy or (s.parts.legacy or 0)>0
			title.Text=preview.perfect and "4/4 · Juego perfecto" or "Piezas de otro reloj · "..foreign.."/4"
			outcome.Text=preview.name
			sale.Text="Venta  "..ctx.fmt(G.saleQuote(preview.sell,1,s.coinMultiplier))
			income.Text="Vitrina  +"..L.formatBig(L.watchIncomePerMinute(preview.key)*s.coinMultiplier).."/min"
			luck.Text=string.format("Suerte  +%.2f%%",preview.luck*100)
			note.Text=(legacy and (allowed and "Usa la pieza del legado.  " or "Falta la pieza del legado.  ") or "")
				..(foreign>0 and penalty or "Revisa el resultado antes de armar.")
			action.Text=allowed and "Armar reloj" or "Falta el legado"
			K.enable(action,allowed and not pending,K.green)
			return
		end

		local missing
		prepared,missing=G.prepare(s.pieces,id,slots)
		local predicted=prepared and L.assemblePreview(id,prepared)
		note.Text=predicted and (predicted.perfect and "Juego perfecto disponible · Completar solo coloca las piezas." or
			"De otro reloj · "..predicted.foreign.."/4.  "..warning(predicted.foreign)) or "Falta  ·  "..table.concat(missing,", ")
		action.Text="Completar marcos"
		K.enable(action,prepared~=nil and not pending,K.green)
		sort.Text=modes[mode]
		title.Text= "Bandeja · "..D.PieceClasses[nextSlot].name.."   ·   "..#slots.."/4"
		-- Mantener desplazamiento y foco si solo cambiaron las monedas.
		local keys={}
		for k,n in s.pieces do table.insert(keys,k.."="..n) end
		table.sort(keys)
		local current=table.concat(keys,";")
		if signature~=current then
			signature=current
			K.clear(tray)
			tray.CanvasPosition=Vector2.zero
			local list=options(s.pieces,nextSlot,id,mode)
			self.noPieces=#list==0
			for n,piece in list do
				local mine=piece.watchId==id
				local button=K.button(tray,"",0,0,252,48,mine and K.blue or K.card,function()
					if not pending and nextSlot==#slots+1 and (state.pieces[piece.key] or 0)>0 then
						ctx.sound("encajar")
						table.insert(slots,piece.key)
						redraw()
					end
				end)
				button.Name="Pieza"..n
				button.SelectionOrder=n
				button.NextSelectionUp=n>3 and tray:FindFirstChild("Pieza"..(n-3)) or sort
				if n>3 then button.NextSelectionUp.NextSelectionDown=button end
				button.LayoutOrder=n
				K.text(button,piece.watch.name,3,1,186,23,15,K.white,true)
				K.text(button,piece.rarityName..(mine and "" or " · Ajena"),3,24,186,21,14,mine and K.teal or K.gold,true)
				K.text(button,"×"..piece.count,191,4,44,40,15,K.gold)
			end
		end
		empty.Visible=self.noPieces
		empty.Text="Busca "..string.lower(D.PieceClasses[nextSlot].name).." en las casas."
	end
	return self
end

return Workshop

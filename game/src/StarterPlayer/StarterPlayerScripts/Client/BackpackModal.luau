local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Commerce=require(Shared.Commerce)
local D=require(Shared.GameData)
local L=require(Shared.PlayerLogic)
local I=require(Shared.InterfaceLogic)
local K=require(script.Parent.Kit)
local Config=require(Shared.Config)
local Stage=require(script.Parent.PetStage)
local Bag={}
local pets={phoenix="ChronoPhoenix",titan="QuartzTitan",chronolord="TimeLord",supreme="SupremePet",mouse="Mouse",cat="Cat",hawk="Hawk",fox="Fox",dragon="Dragon"}
local pieceIcons={"Case","Movement","Dial","Hands"}

function Bag.new(ctx)
	local box=ctx.modals:window("backpack","Mochila","Backpack",850,490)
	local capacity=K.text(box,"",262,9,522,38,17,K.white)
	local body=K.scroll(box,17,118,816,302)
	local layout=K.make("UIListLayout",body,{Padding=UDim.new(0,8),SortOrder=Enum.SortOrder.LayoutOrder})
	local watches=require(script.Parent.BagWatches).new(ctx,box)
	local self={tab=2,fold={}}
	local search=K.make("TextBox",box,{Position=K.at(18,120),Size=K.at(421,42),PlaceholderText="Buscar mascota o rareza",
		BackgroundColor3=K.ink,TextColor3=K.white,PlaceholderColor3=K.muted,Font=Enum.Font.GothamBold,TextSize=16,
		Text="",ClearTextOnFocus=false,Visible=false})
	K.trim(search,9,K.edge)
	local filter
	local function choosePet(id)
		script.Parent:SetAttribute("CompaneroElegido",D.Pets[id] and D.Pets[id].name or nil)
	end
	local function render()
		local s=self.state
		if not s then return end
		body.Visible=self.tab~=2
		search.Visible=self.tab==4
		if filter then filter.Visible=search.Visible end
		body.Position=K.at(17,search.Visible and 170 or 118)
		body.Size=K.at(816,search.Visible and 250 or 302)
		watches(s,self.tab==2)
		local old=body.CanvasPosition
		K.clear(body)
		local order=0
		local function row(h)
			order+=1
			local frame=K.frame(body,"Fila"..order,1,0,804,h)
			frame.LayoutOrder=order
			return frame
		end
		local function note(msg)
			K.text(row(43),msg,6,0,787,42,16,K.muted)
		end
		local function slot(grid,icon,title,sub,n)
			local v=K.frame(grid,"Pieza",0,0,192,68,K.card,9,K.edge)
			K.image(v,icon,7,11,44)
			K.text(v,title,57,6,92,25,16,nil,true)
			K.text(v,sub,57,32,128,28,13,K.muted,true)
			local badge=K.frame(v,"Cantidad",151,5,37,24,K.ink,7)
			K.text(badge,"×"..n,1,1,35,22,14,K.gold)
		end
		local function grid(n)
			local v=row(math.ceil(n/4)*76)
			K.grid(v,192,68,8)
			return v
		end
		if self.tab==1 then
			if s.carriedCount>0 then
				note("Botín en riesgo · Vuelve a la base para guardar")
				local g=grid(s.carriedCount)
				for k,n in s.carriedPieces do
					local info=L.pieceInfo(k)
					slot(g,pieceIcons[info.classIndex],info.className,info.watch.name,n)
				end
				for k,n in s.carried do slot(g,"PartsCrate",D.Parts[k].name,"En tránsito",n) end
			end
			for _,group in I.groups(s) do
				local id=group.id
				local pet=D.Pets[id]
				local head=row(48)
				local b=K.button(head,"",1,1,798,46,K.card,function()
					choosePet(id)
					self.fold[id]=not self.fold[id]
					render()
				end)
				K.image(b,pets[id] or "PartsCrate",2,3,40)
				K.text(b,pet and pet.name or "Inventario común",54,2,226,42,18,K.gold,true)
				K.text(b,pet and pet.rarity or "",285,2,125,42,15,K.muted)
				K.text(b,pet and string.format("×%.2f",1+s.petBonuses[id]) or "",420,2,96,42,17,K.teal)
				K.text(b,#group.keys..(#group.keys==1 and " tipo" or " tipos"),531,2,172,42,15)
				K.text(b,self.fold[id] and "+" or "−",728,2,44,42,23,K.gold)
				if self.fold[id] or #group.keys==0 then continue end
				local g=grid(#group.keys)
				for _,key in group.keys do
					local info=L.pieceInfo(key)
					slot(g,pieceIcons[info.classIndex],info.className,info.watch.name.." · "..info.rarityName,s.pieces[key])
				end
			end
			if not next(s.pieces) then note("Busca piezas en los muebles de las casas.") end
			for _,id in D.PartOrder do
				local n=s.parts[id] or 0
				if n<=0 then continue end
				local r=row(48)
				local title=D.Parts[id].name
				if id=="legacy" then
					for _,part in D.LegacyPieces do if part.id==s.legacyVariant then title=part.name.." · Herencia" end end
				end
				K.image(r,"PartsCrate",6,2,44)
				K.text(r,title.."  ×"..n,60,0,378,48,17,K.gold,true)
				if not D.Parts[id].protected then
					K.button(r,"Tirar 1",480,3,145,40,K.red,function() ctx.request("discardPart",id,1) end)
					K.button(r,"Tirar lote",640,3,152,40,K.red,function()
						ctx.request("discardPart",id,math.min(n,require(Shared.Config).MAX_SELL_AMOUNT))
					end)
				end
			end
		elseif self.tab==3 then
			for _,id in D.EggOrder do
				local n=s.capsules[id] or 0
				if n<=0 then continue end
				local r=row(60)
				Stage.portrait(r,id)
				K.text(r,D.Eggs[id].name.."  ×"..n,78,0,451,58,18,K.gold,true)
				local allowed=s.petCount<Config.MAX_PETS and (s.randomAllowed or Commerce.freeCapsules(s,id)>0)
				local open=K.button(r,allowed and "Abrir" or "No disponible",583,6,205,45,K.green,function() ctx.request("openCapsule",id) end)
				K.enable(open,allowed)
			end
			if order==0 then note("Consigue cápsulas en el Criadero o en Premios.") end
		else
			note(string.format("Mascotas %d/%d   ·   Equipados %d/%d   ·   Multiplicador ×%.2f",s.petCount,Config.MAX_PETS,s.equippedCount,s.petSlots,s.petMultiplier))
			for _,id in D.PetOrder do
				local n=s.pets[id] or 0
				if n<1 or (self.only and (s.equipped[id] or 0)<1) then continue end
				local haystack=D.Pets[id].name.." "..D.Pets[id].rarity
				if not haystack:lower():find(search.Text:lower(),1,true) then continue end
				local r=row(60)
				local used=s.equipped[id] or 0
				Stage.portrait(r,id,pets[id])
				K.text(r,string.format("%s ×%d   ·   +%.0f%%",D.Pets[id].name,n,s.petBonuses[id]*100),73,0,350,58,17,K.gold,true)
				K.enable(K.button(r,"Equipar",447,7,160,43,K.green,function() choosePet(id) ctx.request("equipPet",id) end),used<n and s.equippedCount<s.petSlots)
				K.enable(K.button(r,"Quitar ("..used..")",620,7,168,43,K.blue,function() choosePet(nil) ctx.request("unequipPet",id) end),used>0,K.blue)
			end
			if order==1 then note(s.petCount==0 and "Abre una cápsula para conocer a tu primer compañero." or "Sin coincidencias.") end
		end
		body.CanvasPosition=old
	end
	search:GetPropertyChangedSignal("Text"):Connect(function() if self.tab==4 then body.CanvasPosition=Vector2.zero render() end end)
	filter=K.button(box,"Todas",453,120,370,42,K.blue,function()
		body.CanvasPosition=Vector2.zero
		self.only=not self.only
		filter.Text=self.only and "Solo equipadas" or "Todas"
		render()
	end)
	filter.Visible=false
	local tabs={"Relojes","Piezas","Cápsulas","Compañeros"}
	self.choose=K.tabs(box,tabs,18,68,812,function(tab)
		self.tab=({2,1,3,4})[tab]
		self.selected=nil
		body.CanvasPosition=Vector2.zero
		render()
	end)
	self.choose(1)
	local auto=K.button(box,"Auto-Equipar",18,433,258,43,K.green,function() ctx.request("equipBest","") end)
	K.button(box,"Ver rutas",292,433,258,43,K.blue,function() ctx.open("routes") end)
	K.button(box,"Mejorar Mochila",566,433,264,43,K.blue,function() ctx.open("robux","bigBackpack") end)
	function self:reset() watches(self.state,false) self.signature=nil end
	function self:update(s)
		self.state=s
		capacity.Text=string.format("En la mochila %d/%d   ·   En mano %d/%d",s.partCount+s.carriedCount,s.capacity,s.carriedCount,s.carryCapacity)
		if s.carriedCount>0 and (s.freeSpace==0 or s.carriedCount>=s.carryCapacity) then
			capacity.Text..=" · Regresa a la base"
		end
		local function sum(t)
			local count=0
			for _,n in t do count+=n end
			return count
		end
		local counts={sum(s.watches),sum(s.pieces)+sum(s.parts)+s.carriedCount,sum(s.capsules),sum(s.pets)}
		for i,label in tabs do box[label].Text=label.." · "..counts[i] end
		K.enable(auto,s.petCount>0)
		local signature=game:GetService("HttpService"):JSONEncode({s.pieces,s.parts,s.carried,s.carriedPieces,s.pets,s.equipped,s.capsules,s.watches,s.recipes,s.freeSpace,s.petSlots,s.petBonuses,s.randomAllowed,s.paidCapsules,s.coinMultiplier,s.museum})
		if signature==self.signature then return end
		self.signature=signature
		render()
	end
	return self
end
return Bag

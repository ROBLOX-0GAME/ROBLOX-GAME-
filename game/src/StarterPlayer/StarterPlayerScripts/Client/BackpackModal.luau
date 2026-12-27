local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Commerce=require(Shared.Commerce)
local D=require(Shared.GameData)
local L=require(Shared.PlayerLogic)
local I=require(Shared.InterfaceLogic)
local K=require(script.Parent.Kit)
local Bag={}
local pets={phoenix="ChronoPhoenix",titan="QuartzTitan",chronolord="TimeLord",supreme="SupremePet",mouse="Mouse",cat="Cat",hawk="Hawk",fox="Fox",dragon="Dragon"}
local pieceIcons={"Case","Movement","Dial","Hands"}

function Bag.new(ctx)
	local box=ctx.modals:window("backpack","Mochila","Backpack",850,490)
	local capacity=K.text(box,"",505,12,270,34,16,K.teal)
	local body=K.scroll(box,17,118,816,302)
	local layout=K.make("UIListLayout",body,{Padding=UDim.new(0,8),SortOrder=Enum.SortOrder.LayoutOrder})
	local self={tab=1,fold={}}
	local function render()
		local s=self.state
		if not s then return end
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
		elseif self.tab==2 then
			for key,n in s.watches do
				if n<1 then continue end
				local info=L.watchInfo(key)
				local recipe=s.recipes[key]
				local selected=recipe and self.selected==key and self.recipe==recipe
				local r=row(selected and 166 or 60)
				K.image(r,"Blueprint",7,4,50)
				K.text(r,info.name.."  ×"..n,67,3,498,50,17,K.gold,true)
				local b=K.button(r,selected and "Cancelar" or recipe and "Desmontar" or "Sin receta",578,6,210,42,K.blue,function()
					self.selected=not selected and key or nil
					self.recipe=recipe
					render()
				end)
				K.enable(b,recipe~=nil,K.blue)
				if selected then
					local pieces={}
					for _,k in string.split(recipe,",") do
						local p=L.pieceInfo(k)
						table.insert(pieces,p.name.." ("..p.rarityName..")")
					end
					if info.watch.needsLegacy then table.insert(pieces,"Herencia") end
					local desc=K.text(r,"Se consume 1 reloj. Recuperas "..table.concat(pieces,", ")..".",12,57,551,98,15,K.white,true)
					desc.TextWrapped=true
					local confirm=K.button(r,s.freeSpace>=4 and "Confirmar" or "Faltan espacios",578,86,210,46,K.red,function()
						self.selected=nil
						render()
						ctx.request("dismantle",D.WatchIndex[info.id]..":"..recipe)
					end)
					K.enable(confirm,s.freeSpace>=4,K.red)
				end
			end
			if order==0 then note("Arma un reloj o retíralo de la vitrina para verlo aquí.") end
		elseif self.tab==3 then
			for _,id in D.EggOrder do
				local n=s.capsules[id] or 0
				if n<=0 then continue end
				local r=row(60)
				K.image(r,id=="cosmic" and "CosmicCapsule" or "GoldCapsule",6,3,54)
				K.text(r,D.Eggs[id].name.."  ×"..n,78,0,451,58,18,K.gold,true)
				local allowed=s.randomAllowed or Commerce.freeCapsules(s,id)>0
				local open=K.button(r,allowed and "Abrir" or "No disponible",583,6,205,45,K.green,function() ctx.request("openCapsule",id) end)
				K.enable(open,allowed)
			end
			if order==0 then note("Consigue cápsulas en el Criadero o en Premios.") end
		else
			note(string.format("Equipados %d/%d   ·   Multiplicador ×%.2f",s.equippedCount,s.petSlots,s.petMultiplier))
			for _,id in D.PetOrder do
				local n=s.pets[id] or 0
				if n<1 then continue end
				local r=row(60)
				local used=s.equipped[id] or 0
				K.image(r,pets[id],6,3,54)
				K.text(r,string.format("%s ×%d   ·   +%.0f%%",D.Pets[id].name,n,s.petBonuses[id]*100),73,0,350,58,17,K.gold,true)
				K.enable(K.button(r,"Equipar",447,7,160,43,K.green,function() ctx.request("equipPet",id) end),used<n and s.equippedCount<s.petSlots)
				K.enable(K.button(r,"Quitar ("..used..")",620,7,168,43,K.blue,function() ctx.request("unequipPet",id) end),used>0,K.blue)
			end
			if order==1 then note("Abre una cápsula para conocer a tu primer compañero.") end
		end
		body.CanvasPosition=old
	end
	self.choose=K.tabs(box,{"Piezas","Relojes","Cápsulas","Compañeros"},18,68,812,function(tab)
		self.tab=tab
		self.selected=nil
		body.CanvasPosition=Vector2.zero
		render()
	end)
	self.choose(1)
	local auto=K.button(box,"Auto-Equipar",18,433,258,43,K.green,function() ctx.request("equipBest","") end)
	K.button(box,"Desmontar",292,433,258,43,K.blue,function() self.choose(2) end)
	K.button(box,"Mejorar Mochila",566,433,264,43,K.blue,function() ctx.open("robux","bigBackpack") end)
	function self:reset() self.selected=nil self.signature=nil end
	function self:update(s)
		self.state=s
		capacity.Text=string.format("%d / %d   ·   %d libres",s.partCount+s.carriedCount,s.capacity,s.freeSpace)
		K.enable(auto,s.petCount>0)
		local signature=game:GetService("HttpService"):JSONEncode({s.pieces,s.parts,s.carried,s.carriedPieces,s.pets,s.equipped,s.capsules,s.watches,s.recipes,s.freeSpace,s.petSlots,s.petBonuses,s.randomAllowed,s.paidCapsules})
		if signature==self.signature then return end
		self.signature=signature
		render()
	end
	return self
end
return Bag

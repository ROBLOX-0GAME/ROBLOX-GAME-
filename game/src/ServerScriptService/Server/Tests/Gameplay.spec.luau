-- DEV-028. Todos los perfiles de estos ensayos viven en memoria.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage.Shared
local L = require(Shared.PlayerLogic)
local G = require(Shared.Gameplay)
local D = require(Shared.GameData)

local function route(data)
	L.advanceTutorial(data)
	return G.objective(L.buildView(data))
end

return function(t)
	t.test("Primer ciclo de juego con clases repetidas, venta y vitrina",function()
		local d=L.newData()
		t.ok(L.claimLegacy(d,.3),"legado")
		t.eq(route(d),"treadmill","entrenar")
		L.trainTick(d,1000)
		t.eq(route(d),"house","salir")
		local function fetch(slot)
			t.ok(L.stealPiece(d,L.pieceKey("pocket",slot,1),.999,10),"robo")
			t.eq(route(d),"home","guardar")
			t.eq(L.depositLoot(d),1,"depósito")
		end
		for _,slot in {1,1,2,2,3} do fetch(slot) end
		local dest,_,needed=route(d)
		t.eq(dest,"house","no enviar al taller sin manecillas")
		t.ok(needed[4] and not needed[1],"clase pendiente")
		local function craft()
			t.eq(route(d),"workshop","mesa")
			local keys=G.prepare(d.pieces,"pocket",{})
			local ok,_,_,key=L.craft(d,D.WatchIndex.pocket..":"..table.concat(keys,","))
			t.ok(ok,"armado")
			return key
		end
		fetch(4)
		local first=craft()
		t.eq(route(d),"shop","tienda")
		t.ok(L.sell(d,first,1),"venta")
		t.eq(route(d),"house","segundo reloj")
		fetch(3)
		fetch(4)
		local second=craft()
		t.eq(route(d),"plot","vitrina")
		t.ok(L.display(d,second),"exhibir")
		t.eq(route(d),"plot","mejora")
		t.ok(L.buyUpgrade(d,"museum"),"primera vitrina adicional")
		t.eq(route(d),nil,"tutorial completo")
		t.eq(#L.advanceTutorial(d),0,"sin doble premio")
	end)

	t.test("La mesa cuenta clases distintas, no copias repetidas",function()
		local d=L.newData()
		d.pieces[L.pieceKey("royal",1,4)]=10
		for slot=1,2 do d.pieces[L.pieceKey("pocket",slot,1)]=1 end
		t.eq(G.suggestTarget(d),D.WatchIndex.pocket,"dos clases distintas")
	end)

	t.test("Preparar no consume, respeta la elección y reserva rarezas",function()
		local d=L.newData()
		local chosen={L.pieceKey("royal",1,3)}
		d.pieces[chosen[1]]=1
		for slot=1,4 do d.pieces[L.pieceKey("pocket",slot,2)]=1 end
		d.pieces[L.pieceKey("pocket",2,9)]=1
		d.pieces[L.pieceKey("royal",3,1)]=1
		local keys=G.prepare(d.pieces,"pocket",chosen)
		t.eq(keys[1],chosen[1],"manual")
		t.eq(keys[2],L.pieceKey("pocket",2,2),"reservar la rara")
		t.eq(keys[3],L.pieceKey("pocket",3,2),"preferir el modelo")
		t.eq(#chosen,1,"sin mutación")
		t.eq(d.pieces[keys[4]],1,"sin consumo")
		t.eq(L.assemblePreview("pocket",keys).foreign,1,"penalización visible")
	end)

	t.test("Pérdida de la carga y mochila llena cambian el destino",function()
		local d=L.newData()
		d.introDone=true
		d.tutorial=3
		L.trainTick(d,1000)
		local key=L.pieceKey("royal",2,1)
		t.ok(L.stealPiece(d,key,.999,1),"robo")
		t.eq(route(d),"home","a salvo")
		L.loseLoot(d)
		t.eq(route(d),"house","recuperación")
		d.pieces[key]=L.buildView(d).capacity
		t.eq(route(d),"shop","hacer espacio")
	end)

	t.test("Si se exhibe antes de vender, la guía permite recuperar el reloj",function()
		local d=L.newData()
		d.introDone=true
		d.tutorial=4
		d.museum[L.watchKey("royal",1,0)]=1
		t.eq(route(d),"plot","retirar")
	end)
	t.test("Tras el tutorial la ruta vuelve solo con la carga llena",function()
		local d=L.newData()
		d.introDone=true
		d.tutorial=#D.Tutorial+1
		d.upgrades.carry=1
		local key=L.pieceKey("pocket",1,1)
		t.ok(L.stealPiece(d,key,.999,10),"primer objeto")
		t.eq(route(d),nil,"queda espacio")
		t.ok(L.stealPiece(d,key,.999,10),"segundo objeto")
		t.eq(route(d),"home","llena")
		local _,coins=L.depositLoot(d)
		t.eq(coins,20,"monedas depositadas")
		t.eq(route(d),nil,"sin botín")
	end)

	t.test("La combinación sugerida sigue siendo válida para los 18 modelos",function()
		for _,id in D.WatchOrder do
			local d=L.newData()
			d.parts.legacy=1
			for slot=1,4 do d.pieces[L.pieceKey(id,slot,4)]=1 end
			t.eq(G.suggestTarget(d),D.WatchIndex[id],id)
			local keys=G.prepare(d.pieces,id,{})
			t.ok(L.assemblePreview(id,keys).perfect,id)
		end
	end)
	t.test("Los importes del lote coinciden con el servidor con mascotas equipadas",function()
		local d=L.newData()
		d.pets.mouse=3
		d.equipped.mouse=3
		local w=L.watchKey("pocket",1,0)
		local k=L.pieceKey("pocket",1,1)
		d.watches[w]=3
		d.pieces[k]=3
		d.parts.gear=3
		for _,case in {
			{L.sell,w,L.watchInfo(w).sell},
			{L.sellPiece,k,L.pieceSellValue(k)},
			{L.sellPart,"gear",D.Parts.gear.sell},
		} do
			local before=d.coins
			local shown=G.saleQuote(case[3],3,L.buildView(d).coinMultiplier)
			t.ok(case[1](d,case[2],3),"venta del lote")
			t.eq(d.coins-before,shown,"cobro de "..case[2])
		end
	end)
end

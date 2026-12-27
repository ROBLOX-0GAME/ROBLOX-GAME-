local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local L = require(Shared.PlayerLogic)
local G = require(Shared.Gameplay)
local D = require(Shared.GameData)
local Config = require(Shared.Config)

local function craft(d, rank)
	local keys={}
	for i=1,4 do
		local k=L.pieceKey("pocket",i,rank)
		d.pieces[k]=1
		keys[i]=k
	end
	local req=D.WatchIndex.pocket..":"..table.concat(keys,",")
	local ok,_,_,key=L.craft(d,req)
	assert(ok)
	return key,req
end

local function fixture()
	local d=L.newData()
	local old,recipe=craft(d,1)
	assert(L.display(d,old))
	d.museum[old]=L.museumSlots(d)
	local new,second=craft(d,4)
	return d,old,new,recipe,second
end

return function(t)
	t.test("Vitrina llena, pronóstico de monedas y suerte con bonos",function()
		local d,old,new=fixture()
		d.pets.cat=1
		L.equipPet(d,"cat")
		d.passes.moneyX2=true
		local v=L.buildView(d)
		local estimate=G.displayQuote(v,new,old)
		t.eq(v.museum[old],v.museumSlots,"sin mutación")
		t.ok(estimate and estimate.delta>0,"mejora")
		t.ok(L.swapDisplay(d,new..":"..old),"cambio")
		t.ok(math.abs(estimate.total-L.museumIncomePerMinute(d))<.0001,"ingreso")
		t.eq(estimate.luck,L.plotLuck(d),"suerte")
		t.eq(L.museumCount(d),v.museumSlots,"plazas")
		local balance=d.coins
		for _=1,60//Config.MUSEUM_TICK_SECONDS do L.collectIncome(d) end
		t.ok(math.abs(d.coins-balance-estimate.total)<1.001,"fracciones")
	end)
	t.test("La sustitución conserva ambas recetas y no repite premios",function()
		local d,old,new,recipe,second=fixture()
		local xp=d.xp
		t.ok(L.swapDisplay(d,new..":"..old),"confirmar")
		t.ok(not L.swapDisplay(d,new..":"..old),"clic repetido")
		t.ok(L.dismantle(d,recipe),"original en mochila")
		t.ok(not L.dismantle(d,second),"exhibido protegido")
		t.ok(L.withdraw(d,new),"retirar")
		t.ok(L.dismantle(d,second),"segunda receta")
		t.eq(d.xp,xp,"sin XP por traslado")
		t.eq(d.stats.sold,0,"sin venta")
	end)
	t.test("Cancelar por estado obsoleto o capacidad no mueve ningún reloj",function()
		local d,old,new=fixture()
		d.watches[old]=Config.MAX_WATCHES_PER_TYPE
		t.ok(not L.swapDisplay(d,new..":"..old),"lleno")
		t.ok(not L.swapDisplay(d,old..":"..old),"mismo")
		t.ok(not L.swapDisplay(d,"dato mal formado"),"formato")
		t.eq(d.watches[new],1,"sigue guardado")
		t.eq(d.museum[old],L.museumSlots(d),"exposición intacta")
		d.watches[old]=nil
		L.withdraw(d,old)
		t.ok(not L.swapDisplay(d,new..":"..old),"quedó un hueco")
		t.ok(G.displayQuote(L.buildView(d),new,nil)~=nil,"exhibir directamente")
	end)
	t.test("Todos los pares de relojes del catálogo caben en Action",function()
		for _,id in D.WatchOrder do
			local key=L.watchKey(id,#D.Rarities,#D.PieceClasses)
			t.ok(#key*2+1<=40,id)
		end
	end)
end

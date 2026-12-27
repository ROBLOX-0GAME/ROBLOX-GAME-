local ReplicatedStorage = game:GetService("ReplicatedStorage")
local L = require(ReplicatedStorage.Shared.PlayerLogic)

return function(t)
	local key = L.pieceKey("royal", 2, 4)

	t.test("QA-001 entrega única incluso si la base se comprueba dos veces", function()
		local d = L.newData()
		local inicio = d.coins
		t.ok(L.stealPiece(d, key, 0.99, 10), "robo")
		t.eq(d.coins, inicio, "sin anticipo")
		L.depositLoot(d)
		local cantidad, pago = L.depositLoot(d)
		t.eq(cantidad, 0, "segunda entrega vacía")
		t.eq(pago, 0, "sin segundo pago")
		t.eq(d.coins, inicio + 10, "saldo")
		t.eq(d.pieces[key], 1, "pieza única")
		t.eq(d.stats.earned, 10, "ingreso único")
		t.eq(d.stats.collected, 1, "recuento único")
	end)

	t.test("QA-001 perder una pieza repetida conserva la guardada", function()
		local d = L.newData()
		t.ok(L.stealPiece(d, key, 0.99, 10), "primer robo")
		L.depositLoot(d)
		local saldo = d.coins
		t.ok(L.stealPiece(d, key, 0.99, 80), "segundo robo")
		t.eq(L.loseLoot(d), 1, "captura")
		t.eq(L.loseLoot(d), 0, "segunda pérdida vacía")
		L.depositLoot(d)
		t.eq(d.coins, saldo, "sin pago por lo perdido")
		t.eq(d.pieces[key], 1, "pieza anterior intacta")
		t.eq(d.stats.collected, 1, "sin progreso extra")
	end)

	local Claim = require(script.Parent.Parent.Services.LootClaim)
	local Config = require(ReplicatedStorage.Shared.Config)
	local Data = require(ReplicatedStorage.Shared.GameData)
	local function trained()
		local d=L.newData()
		L.trainTick(d,1000)
		return d
	end
	local function fixture()
		local house = {min=Vector3.new(-13,-5,-12),max=Vector3.new(13,12,12),zoneIndex=1,zone=Data.Zones[1]}
		local item = {Parent=house,Position=Vector3.new(7,2,3)}
		return house,{item=item,key=key},item
	end
	t.test("QA-002 dos perfiles, una sola entrega por mueble",function()
		for _,boss in {false,true} do
			local h,spot,item=fixture()
			if boss then spot.kind="boss" spot.key="gear" end
			local a,b=trained(),trained()
			t.ok(Claim.take(h,spot,item,a,item.Position,true,.99),"primero")
			t.ok(not Claim.take(h,spot,item,b,item.Position,true,.99),"segundo")
			t.eq(L.carriedCount(a),1,"único")
			t.eq(L.carriedCount(b),0,"sin copia")
			t.eq(L.depositLoot(a),1,"guardado")
			t.eq(L.depositLoot(b),0,"sin ingreso")
		end
	end)
	t.test("QA-002 carga llena deja el objeto para el siguiente visitante",function()
		local h,spot,item=fixture()
		local a,b=trained(),trained()
		L.stealPart(a,"gear",.99,11)
		t.ok(not Claim.take(h,spot,item,a,item.Position,true,.99),"sin espacio")
		t.ok(Claim.take(h,spot,item,b,item.Position,true,.99),"segundo")
		t.eq(a.carried.gear,1,"conserva carga")
		t.eq(a.carriedCoins,11,"conserva saldo en tránsito")
	end)
	t.test("QA-002 reinicio, carrera cerrada y objeto caducado",function()
		local h,spot,item=fixture()
		local d=trained()
		t.ok(not Claim.take(h,spot,item,L.newData(),item.Position,true,.99),"sin velocidad de acceso")
		spot.item=table.clone(item)
		t.ok(not Claim.take(h,spot,item,d,item.Position,true,.99),"evento antiguo")
		t.ok(not Claim.take(h,spot,spot.item,d,item.Position,false,.99),"zona cerrada")
		t.ok(not Claim.take(h,spot,spot.item,d,Vector3.new(7,-6,3),true,.99),"bajo el suelo")
		t.ok(not Claim.take(h,spot,spot.item,d,Vector3.new(-12,2,-10),true,.99),"lejos")
		t.ok(Claim.take(h,spot,spot.item,d,item.Position,true,.99),"reapertura")
	end)
	t.test("QA-002 prioridad del visitante más antiguo y desempate estable",function()
		local a,b,c={UserId=5},{UserId=2},{UserId=7}
		local visitors={[a]=10,[b]=10,[c]=7}
		local waitTime=Config.OWNER_WAKE_SECONDS
		t.ok(not Claim.nextVisitor(visitors,waitTime+6),"sigue dormido")
		t.eq(Claim.nextVisitor(visitors,waitTime+10),c,"primero")
		visitors[c]=nil
		t.eq(Claim.nextVisitor(visitors,waitTime+10),b,"simultáneos")
		t.eq(visitors[a],10,"temporizador intacto")
	end)
end

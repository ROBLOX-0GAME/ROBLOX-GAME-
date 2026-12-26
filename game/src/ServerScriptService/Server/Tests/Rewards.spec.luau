-- ART-029. Datos de prueba aislados. No se escriben perfiles ni se simulan recibos.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local shared = ReplicatedStorage.Shared
local logic = require(shared.PlayerLogic)
local data = require(shared.GameData)
local config = require(shared.Config)

return function(t)
	for _,eggId in data.EggOrder do
		t.test("El resultado coincide con la mascota entregada por "..eggId,function()
			local d=logic.newData()
			d.capsules[eggId]=1
			local ok,_,pet=logic.openCapsule(d,eggId,.38)
			t.ok(ok and data.Eggs[eggId].chances[pet],"resultado válido")
			t.eq(d.pets[pet],1,"solo una mascota")
			local again,_,duplicate=logic.openCapsule(d,eggId,.38)
			t.eq(again,false,"sin segunda apertura")
			t.eq(duplicate,nil,"no presentar un premio inexistente")
		end)
	end
	t.test("La compra descuenta el precio una vez y conserva el identificador",function()
		local d=logic.newData()
		d.coins=data.Eggs.brass.cost
		local ok,_,pet=logic.hatchEgg(d,"brass",.05)
		t.ok(ok and d.pets[pet]==1,"mascota entregada")
		t.eq(d.coins,0,"coste")
		local fail,_,missing=logic.hatchEgg(d,"brass",.05)
		t.eq(fail,false,"faltan monedas")
		t.eq(missing,nil,"sin premio")
	end)
	t.test("El límite de mascotas conserva la cápsula",function()
		local d=logic.newData()
		d.pets.mouse=config.MAX_PETS
		d.capsules.gold=1
		local ok,_,pet=logic.openCapsule(d,"gold",.42)
		t.eq(ok,false,"sin espacio")
		t.eq(pet,nil,"sin premio")
		t.eq(d.capsules.gold,1,"cápsula guardada")
	end)
	t.test("Los 18 relojes coinciden con la vista previa de armado",function()
		for i,id in data.WatchOrder do
			local d=logic.newData()
			local keys={}
			d.parts.legacy=1
			for slot=1,4 do
				keys[slot]=logic.pieceKey(id,slot,4)
				d.pieces[keys[slot]]=1
			end
			local info=logic.assemblePreview(id,keys)
			t.ok(info and info.perfect,id)
			local ok,_,_,key=logic.craft(d,i..":"..table.concat(keys,","))
			t.ok(ok,id)
			t.eq(key,info.key,"clave confirmada")
			t.eq(d.watches[info.key],1,"reloj entregado")
		end
	end)
	t.test("El perfil conserva premios y descarta el botín en tránsito",function()
		local http=game:GetService("HttpService")
		local d=logic.newData()
		local key=logic.watchKey("pocket",4,0)
		d.watches[key]=2
		d.pets.mouse=3
		d.equipped.mouse=3
		d.capsules.gold=1
		d.carriedCoins=325
		d.carried[logic.pieceKey("pocket",1,4)]=1
		local restored=logic.reconcile(http:JSONDecode(http:JSONEncode(d)))
		t.eq(restored.watches[key],2,"relojes")
		t.eq(restored.equipped.mouse,math.min(config.MAX_EQUIPPED_PETS,3),"equipadas")
		t.eq(restored.capsules.gold,1,"cápsulas")
		t.eq(restored.carriedCoins,0,"monedas en tránsito")
		t.eq(next(restored.carried),nil,"botín en tránsito")
	end)
	t.test("Sin piezas no se presenta un reloj",function()
		local d=logic.newData()
		local keys={}
		for slot=1,4 do keys[slot]=logic.pieceKey("pocket",slot,1) end
		local ok,_,_,key=logic.craft(d,data.WatchIndex.pocket..":"..table.concat(keys,","))
		t.eq(ok,false,"falta el inventario")
		t.eq(key,nil,"clave ausente")
		t.eq(next(d.watches),nil,"sin entrega")
	end)
end

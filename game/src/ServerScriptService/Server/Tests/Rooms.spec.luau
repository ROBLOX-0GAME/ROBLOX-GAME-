-- ART-030
local ReplicatedStorage=game:GetService("ReplicatedStorage")
local logic=require(ReplicatedStorage.Shared.PlayerLogic)
local config=require(ReplicatedStorage.Shared.Config)
return function(t)
	t.test("DEC-033 · la carga antigua se conserva sin vender otra plaza",function()
		local data=logic.newData()
		data.upgrades.carry=3
		data=logic.reconcile(data)
		t.eq(logic.carryCapacity(data),4,"conservar compra")
		t.eq(logic.upgradeCost(data,"carry"),nil,"sin venta")
	end)
	t.test("DEC-033 · dos mejoras por 100 y 1000",function()
		local data=logic.newData()
		data.coins=1100
		for _,cost in {100,1000} do
			t.eq(logic.upgradeCost(data,"carry"),cost,"precio")
			t.ok(logic.buyUpgrade(data,"carry"),"mejora")
		end
		t.eq(logic.carryCapacity(logic.reconcile(data)),3,"carga total")
		t.eq(data.coins,0,"descuento")
	end)
	t.test("DEC-033 · no cambia el aviso de carrera",function()
		t.eq(config.OWNER_WAKE_SECONDS,30,"despertar")
		t.eq(config.RARE_BANNER_SECONDS,3,"aviso raro")
		t.eq(config.ANNOUNCE_SECONDS,6,"aviso normal")
	end)
end

local L = require(game:GetService("ReplicatedStorage").Shared.PlayerLogic)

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
end

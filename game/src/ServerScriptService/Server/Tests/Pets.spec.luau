local ReplicatedStorage=game:GetService("ReplicatedStorage")
local Shared=ReplicatedStorage:WaitForChild("Shared")
local D=require(Shared.GameData)
local L=require(Shared.PlayerLogic)
local Config=require(Shared.Config)
return function(t)
	t.test("ART-040 · El arte no compra ni concede premios",function()
		local d=L.newData()
		d.coins=50000
		for i=1,8 do
			local id=string.format("H%02d",i)
			assert(not L.hatchEgg(d,id,.45))
			assert(not L.openCapsule(d,id,.45))
		end
		for i=1,48 do assert(not L.grantPet(d,string.format("P%02d",i))) end
		assert(d.coins==50000 and L.petCount(d)==0)
	end)
	t.test("ART-040 · No consumir cápsula ni saldo con inventario lleno",function()
		local d=L.newData()
		d.coins=50000
		d.pets.mouse=Config.MAX_PETS
		d.capsules.brass=1
		assert(not L.hatchEgg(d,"brass",.9))
		assert(not L.openCapsule(d,"brass",.9))
		assert(d.capsules.brass==1 and d.coins==50000)
	end)
	t.test("ART-040 · Solo resultados confirmados, una entrega por cápsula",function()
		for _,id in D.EggOrder do
			local d=L.newData()
			d.capsules[id]=1
			local ok,_,pet=L.openCapsule(d,id,.71)
			assert(ok and D.Eggs[id].chances[pet] and L.petCount(d)==1)
			assert(not L.openCapsule(d,id,.71))
			assert(L.petCount(d)==1)
		end
	end)
end

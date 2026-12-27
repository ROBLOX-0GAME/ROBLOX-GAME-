local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Plan = require(Shared.RoutePlan)
local D = require(Shared.GameData)
local L = require(Shared.PlayerLogic)

local function profile()
	local s = L.buildView(L.newData())
	s.settings.guide = 1
	s.introDone = true
	s.highestZone = 2
	return s
end

return function(t)
	t.test("Las dos filas quedan dentro de cada zona y el tiempo crece a igual velocidad",function()
		local previous = 0
		for i in D.Zones do
			local a,b = table.unpack(Plan.rows(i))
			t.ok(a > Plan.bounds[i][1] and b < Plan.bounds[i][2] and b > a,"filas")
			local trip = Plan.trip(i,40)
			t.ok(trip > previous and trip > Plan.trip(i,80),"tiempo")
			previous = trip
		end
	end)
	t.test("Salida por la puerta de cada casa y regreso desde la calle",function()
		for i in D.Zones do
			for _,row in Plan.rows(i) do
				for _,side in {-1,1} do
					local p = Vector3.new(side*48,3,row+7)
					local exit = Plan.exit(p)
					t.eq(exit.Z,row,"eje de la puerta")
					t.eq(exit.X,side*29,"fuera de la casa")
					t.ok(Plan.homeTime(p,80) > Plan.homeTime(exit,80),"tramo interior")
					t.eq(Plan.exit(exit),nil,"calle")
				end
			end
		end
	end)
	t.test("La guía respeta el legado, ajustes y zonas abiertas",function()
		local s = profile()
		t.eq(Plan.resolve(s,3,true),nil,"bloqueada")
		t.eq(Plan.resolve(s,2,true),2,"abierta")
		s.introDone = false
		t.eq(Plan.resolve(s,1,true),nil,"legado")
		s.introDone = true
		s.settings.guide = 0
		t.eq(Plan.resolve(s,1,false),nil,"desactivada")
	end)
	t.test("El regreso termina en la base y no consume el inventario",function()
		local s = profile()
		s.carryCapacity,s.carriedCount = 3,1
		t.eq(Plan.resolve(s,2,false),2,"parcial")
		t.eq(Plan.resolve(s,"home",false),"home","manual")
		s.freeSpace = 0
		t.eq(Plan.resolve(s,2,false),"home","sin espacio")
		t.eq(Plan.resolve(s,"home",true),nil,"en base")
		t.eq(s.carriedCount,1,"solo lectura")
		s.freeSpace,s.carriedCount = 9,3
		t.eq(Plan.resolve(s,2,false),"home","llena")
	end)
end

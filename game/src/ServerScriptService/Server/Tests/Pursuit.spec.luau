-- DEV-029. Geometría temporal, lejos del mapa. Sin perfiles ni premios.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local config = require(ReplicatedStorage.Shared.Config)
local Pursuit = require(script.Parent.Parent.Services.Pursuit)

return function(t)
	local folder = Instance.new("Folder")
	folder.Name = "PruebaCobertura"
	folder.Parent = workspace
	local a = Vector3.new(0,1000,0)
	local b = a + Vector3.new(4,0,0)
	local wall = Instance.new("Part")
	wall.Anchored = true
	wall.Size = Vector3.new(1,10,12)
	wall.Position = (a+b)/2
	wall.Parent = folder
	local route = Pursuit.new(folder)
	t.test("Una pared impide la captura aunque el dueño esté cerca",function()
		t.eq(Pursuit.resolve(route,a,b,1,false),"moving","pared")
		t.eq(Pursuit.resolve(route,b,a,1,false),"moving","otra cara")
	end)
	t.test("La decoración sin colisión no protege de la captura",function()
		wall.CanCollide = false
		t.eq(Pursuit.resolve(route,a,b,1,false),"caught","sin colisión")
	end)
	t.test("La base y el final del tiempo tienen prioridad",function()
		t.eq(Pursuit.resolve(route,a,a,0,true),"escaped","base")
		t.eq(Pursuit.resolve(route,a,b,config.CHASE_MAX_SECONDS,false),"escaped","tiempo")
	end)
	t.test("Distancia de captura y pérdida de pista",function()
		local function at(x)
			return Pursuit.resolve(route,a,a+Vector3.new(x,0,0),1,false)
		end
		t.eq(at(config.CATCH_DISTANCE),"caught","límite")
		t.eq(at(config.CATCH_DISTANCE+.1),"moving","fuera de alcance")
		t.eq(at(config.CHASE_LOSE_DISTANCE+1),"escaped","perdió la pista")
	end)
	t.test("Con camino despejado se busca al jugador directamente",function()
		t.eq(Pursuit.destination(route,a,b,a),b,"línea directa")
	end)
	folder:Destroy()
end

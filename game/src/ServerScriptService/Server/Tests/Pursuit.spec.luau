-- DEV-029. Geometría temporal, lejos del mapa. Sin perfiles ni premios.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local logic = require(ReplicatedStorage.Shared.PlayerLogic)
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
	t.test("La captura solo descuenta lo que iba en tránsito y no se duplica",function()
		local d = logic.newData()
		d.coins = 125
		d.parts.gear = 3
		local key = logic.pieceKey("pocket",1,1)
		d.pieces[key] = 2
		d.upgrades.carry = 1
		t.ok(logic.stealPiece(d,key,.99,10),"pieza nueva")
		t.ok(logic.stealPart(d,"gear",.99,5),"pieza antigua")
		local loss = Pursuit.confiscate(d)
		t.ok(loss and loss:find("15 monedas",1,true),"importe en riesgo")
		t.eq(Pursuit.confiscate(d),nil,"sin segundo cobro")
		t.eq(d.coins,125,"saldo")
		t.eq(d.parts.gear,3,"piezas antiguas guardadas")
		t.eq(d.pieces[key],2,"piezas de reloj guardadas")
		t.eq(logic.carriedCount(d),0,"carga vacía")
		t.eq(d.carriedCoins,0,"sin monedas en tránsito")
	end)
end

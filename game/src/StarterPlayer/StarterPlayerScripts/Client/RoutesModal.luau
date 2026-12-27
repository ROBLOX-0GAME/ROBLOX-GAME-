-- DEV-034. Solo elige el destino de la guía local.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local D = require(Shared.GameData)
local Plan = require(Shared.RoutePlan)
local Progress = require(Shared.TrainingProgress)
local K = require(script.Parent.Kit)
local Routes = {}

function Routes.new(ctx)
	local self = {}
	local box = ctx.modals:window("routes","Rutas de botín","PartsCrate",790,462)
	K.text(box,"Monedas por pieza  ·  Ida y vuelta desde la base, sin búsqueda",19,60,559,29,15,K.muted,true)
	local timer = K.text(box,"",580,60,190,29,16,K.teal)
	local grid = K.frame(box,"Zonas",18,95,754,300)
	K.grid(grid,244,68,10)
	local cards = {}
	for i, zone in D.Zones do
		local b = K.make("TextButton",grid,{Name="Zona"..i,Text="",LayoutOrder=i,BackgroundColor3=K.card})
		K.trim(b,10,K.edge)
		local seal = K.frame(b,"Numero",8,8,34,52,K.ink,9)
		local num = K.text(seal,tostring(i),0,0,34,52,20,K.gold)
		local title = K.text(b,zone.name,50,4,184,29,17,K.white,true)
		local coin = K.image(b,"Coin",48,34,26)
		local lock = K.image(b,"Bolt",48,34,26)
		local value = K.text(b,"",77,34,72,26,15,K.gold,true)
		local eta = K.text(b,"",146,34,93,26,14,K.teal)
		cards[i] = {button=b,num=num,title=title,coin=coin,lock=lock,value=value,eta=eta}
		b.Activated:Connect(function()
			if b.Active then ctx.chooseRoute(i) end
		end)
	end
	local info = K.text(box,"",18,401,364,45,16,K.gold,true)
	local home = K.button(box,"Volver a base",393,404,178,42,K.green,function() ctx.chooseRoute("home") end)
	K.button(box,"Quitar ruta",584,404,187,42,K.blue,function() ctx.chooseRoute(nil) end)

	function self:update(s)
		local open = workspace:GetAttribute("RaceOpen") ~= false
		local closeAt = workspace:GetAttribute("RaceCloseAt")
		local left = closeAt and math.max(0,closeAt - workspace:GetServerTimeNow())
		timer.Text = not open and "Zona cerrada" or (left and "Cierre en "..Progress.duration(left) or "")
		local guide = s.introDone and s.settings.guide ~= 0
		local ready = guide and open and s.freeSpace > 0 and s.carriedCount < s.carryCapacity
		K.enable(home,guide and ctx.outside(),K.green)
		local selected = ctx.route()
		info.Text = not s.introDone and "Recoge la pieza del legado"
			or s.settings.guide == 0 and "Activa la guía en Ajustes"
			or not open and "Renovando el botín"
			or s.freeSpace == 0 and s.carriedCount == 0 and "Libera espacio en la mochila"
			or not ready and "Carga llena · Vuelve a la base"
			or s.highestZone == 0 and "Entrena para abrir la primera zona"
			or "Elige una zona para marcar el camino"
		for i, c in cards do
			local zone = D.Zones[i]
			local unlocked = i <= s.highestZone
			local seconds = Plan.trip(i,s.walkSpeed)
			local late = unlocked and left and seconds >= left
			K.enable(c.button,ready and unlocked,selected == i and K.green or K.blue)
			c.num.TextColor3 = unlocked and K.gold or K.muted
			c.title.TextColor3 = unlocked and K.white or K.muted
			c.coin.Visible,c.lock.Visible = unlocked,not unlocked
			c.value.Text = ctx.fmt(unlocked and math.floor(zone.lootCoins*s.coinMultiplier) or zone.minSpeed)
			c.eta.Text = unlocked and "~"..Progress.duration(seconds) or "Velocidad"
			c.eta.TextColor3 = late and K.gold or unlocked and K.teal or K.muted
			if ready and late then info.Text = "Tiempo en oro · El cierre puede alcanzarte" end
		end
	end
	return self
end

return Routes

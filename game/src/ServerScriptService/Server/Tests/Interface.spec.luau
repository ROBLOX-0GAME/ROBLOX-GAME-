local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local D=require(Shared.GameData)
local L=require(Shared.PlayerLogic)
local I=require(Shared.InterfaceLogic)

local function make()
	local d=L.newData()
	local keys={}
	for i=1,4 do
		keys[i]=L.pieceKey("pocket",i,1)
		d.pieces[keys[i]]=1
	end
	local req=D.WatchIndex.pocket..":"..table.concat(keys,",")
	local ok,_,_,key=L.craft(d,req)
	assert(ok)
	return d,key,req,keys
end

return function(t)
	t.test("Cada expositor respeta precio y moneda del catálogo",function()
		for _,id in D.EggOrder do
			local d=L.newData()
			local cost=D.Eggs[id].cost
			assert(not L.hatchEgg(d,id,.1))
			d.coins=cost or 100000000
			local ok=L.hatchEgg(d,id,.1)
			if cost then
				assert(ok and d.coins==0 and L.petCount(d)==1)
			else
				assert(not ok and L.petCount(d)==0)
			end
		end
	end)
	t.test("Cada intervalo ponderado resuelve un único giro gratuito",function()
		local sum,start=0,0
		for _,p in D.SpinPrizes do sum+=p.weight end
		for i,p in D.SpinPrizes do
			local d=L.newData()
			local ok,_,index=L.spinWheel(d,1900000000,(start+p.weight/2)/sum)
			assert(ok and index==i and not L.spinWheel(d,1900000000,0))
			start+=p.weight
		end
	end)
	t.test("Búsqueda literal con tildes, variantes y texto largo",function()
		local a,b=L.watchKey("chrono",1,0),L.watchKey("chrono",3,0)
		local pool={[a]=2,[b]=1,granmaestro=1,desconocido=3}
		local rows=I.searchWatches(pool," CRONOGRAFO ",true,L.watchInfo)
		t.eq(#rows,2,"mismo nombre con dos claves")
		t.eq(rows[1].key,b,"mayor valor")
		t.eq(#I.searchWatches(pool,"campana",false,L.watchInfo),1,"nombre largo")
		t.eq(#I.searchWatches(pool,"[",false,L.watchInfo),0,"sin patrones")
		t.eq(#I.searchWatches({},"",false,L.watchInfo),0,"vacía")
		t.eq(pool.desconocido,3,"desconocido intacto")
		t.eq(I.fold("MÍTICO"),"mitico","mayúsculas")
	end)
	t.test("Ruleta, los siete índices paran bajo el puntero",function()
		local angle=43
		for i in D.SpinPrizes do
			local goal=I.stopAngle(angle,i)
			t.ok(goal-angle>=1800,"vueltas")
			t.ok(math.abs(math.sin(math.rad(goal+(i-1)*360/#D.SpinPrizes)/2))<1e-6,"puntero")
			angle=goal%360
		end
	end)
	t.test("Agrupar preserva cada pila",function()
		local s={pets={cat=2,mouse=1},pieces={a=3,b=2,c=1}}
		local seen={}
		for _,g in I.groups(s) do
			for _,k in g.keys do t.ok(not seen[k],"única") seen[k]=true end
		end
		t.ok(seen.a and seen.b and seen.c and s.pieces.a==3,"completo")
	end)
	t.test("Desmontar tras guardar y exhibir devuelve originales una vez",function()
		local d,key,req,keys=make()
		local xp=d.xp
		t.ok(L.display(d,key),"vitrina")
		t.ok(not L.dismantle(d,req),"exhibido")
		d=L.reconcile(d)
		t.ok(L.withdraw(d,key),"retirar")
		t.ok(L.dismantle(d,req),"recuperar")
		t.ok(not L.dismantle(d,req),"repetición")
		for _,k in keys do t.eq(d.pieces[k],1,"original") end
		t.ok(L.craft(d,req),"rearmar")
		t.eq(d.xp,xp,"sin XP repetida")
		t.eq(d.stats.crafted,1,"sin logro duplicado")
	end)
	t.test("Desmontar respeta capacidad, venta y relojes sin receta",function()
		local d,key,req,keys=make()
		d.pieces[keys[1]]=L.backpackCapacity(d)
		t.ok(not L.dismantle(d,req),"llena")
		d.pieces={}
		t.ok(L.sell(d,key,1),"venta")
		d.watches[key]=1
		t.ok(not L.dismantle(d,req),"sin receta")
	end)
	t.test("La marcha se limita al progreso y se puede fijar",function()
		local d=L.newData()
		local stat=L.speed(d)
		t.ok(L.setSetting(d,"runSpeed",50),"tope")
		t.eq(d.settings.runSpeed,L.speedLimit(d),"límite local")
		t.ok(L.setSetting(d,"lockSpeed",1),"fijar")
		t.ok(not L.setSetting(d,"runSpeed",16),"bloqueada")
		t.ok(L.setSetting(d,"lockSpeed",0),"liberar")
		t.ok(L.setSetting(d,"runSpeed",16),"ajustar")
		t.eq(L.speed(d),stat,"progreso independiente")
	end)
end

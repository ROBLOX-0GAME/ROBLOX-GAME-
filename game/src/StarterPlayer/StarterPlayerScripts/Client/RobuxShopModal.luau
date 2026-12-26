local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local D=require(Shared.GameData)
local Config=require(Shared.Config)
local K=require(script.Parent.Kit)
local Shop={}
local icons={phoenix="ChronoPhoenix",titan="QuartzTitan",chronolord="TimeLord",supremePet="SupremePet",
	fox="GoldCapsule",hawk="Blueprint",dragon="Bolt",moneyX2="Coin",bigBackpack="Backpack",petSlot="SupremePet",
	vip="Star",extraSpin="Wheel",coinsSmall="Coin",coinsMedium="PartsCrate",coinsLarge="Gift"}
function Shop.new(ctx)
	local box=ctx.modals:window("robux","Tienda Robux","Robux",858,496)
	local self={passes={}}
	local function purchase(p,key,pass,x,y,w)
		local item=(pass and D.GamePasses or D.Products)[key]
		local available=((pass and Config.GAMEPASS_IDS or Config.PRODUCT_IDS)[key] or 0)>0
		local price="Comprar · "..item.robux.." R$"
		local b=K.button(p,price,x,y,w,36,K.green,function()
			ctx.request(pass and "buyPass" or "buyProduct",key)
		end)
		if not available then b.Text="Próximamente" K.enable(b,false) end
		if pass then self.passes[key]={button=b,price=b.Text,available=available} end
	end
	local hero=K.frame(box,"Suprema",20,117,212,356,Color3.fromHex("4A3155"),13,K.brass)
	K.gradient(hero,Color3.new(1,1,1),Color3.fromHex("675599"))
	K.text(hero,"Mascota Suprema",8,12,196,32,20,K.gold)
	K.image(hero,"SupremePet",21,53,170)
	K.text(hero,"+20% sobre tu mejor mascota",8,232,196,25,15)
	K.text(hero,"Mejora contigo",8,258,196,24,14,K.teal)
	purchase(hero,"supremePet",true,14,303,184)
	local pages={}
	for i,name in {"Pases","Productos","Mascotas"} do
		pages[i]=K.frame(box,name.."Panel",246,117,594,360)
	end
	self.choose=K.tabs(box,{"Pases","Productos","Mascotas"},20,68,818,function(index)
		for i,page in pages do page.Visible=i==index end
	end)
	for i,order in {D.GamePassOrder,D.ProductOrder} do
		local pass=i==1
		local grid=K.scroll(pages[i],0,0,594,360)
		K.grid(grid,187,111,10)
		for n,key in order do
			if key=="supremePet" then continue end
			local item=(pass and D.GamePasses or D.Products)[key]
			local card=K.frame(grid,key,0,0,187,111,K.card,10,K.edge)
			card.LayoutOrder=n
			K.image(card,item.egg and (item.egg=="gold" and "GoldCapsule" or "CosmicCapsule") or icons[key] or "Bolt",8,9,46)
			local title=K.text(card,item.name,59,6,120,48,16)
			title.TextWrapped=true
			if item.coins then title.Text=item.name.." +"..ctx.fmt(item.coins) end
			if item.trainSeconds then title.Text="Entrenar 5 min" end
			if item.egg then
				K.button(card,"Ver premios",9,65,169,36,K.blue,function() self.choose(3) end)
			else
				purchase(card,key,pass,9,65,169)
			end
		end
	end
	for n,key in {"goldEgg","cosmicCapsule"} do
		local item=D.Products[key]
		local panel=K.frame(pages[3],key,(n-1)*300,0,292,356,K.card,12,n==1 and K.brass or K.teal)
		K.text(panel,item.name,10,7,272,32,20,K.gold)
		K.image(panel,n==1 and "GoldCapsule" or "CosmicCapsule",92,42,108)
		local y=154
		for _,id in D.PetOrder do
			local chance=D.Eggs[item.egg].chances[id]
			if chance then
				K.image(panel,icons[id],14,y,42)
				K.text(panel,D.Pets[id].name,64,y,163,42,16,nil,true)
				K.text(panel,chance.."%",230,y,51,42,16,K.teal)
				y+=47
			end
		end
		purchase(panel,key,false,14,303,264)
	end
	self.choose(1)
	function self:focusBackpack()
		self.choose(1)
		local list=pages[1].Contenido
		list.CanvasPosition=Vector2.zero
		local card=list.bigBackpack
		card.UIStroke.Color=K.gold
		task.delay(3,function() card.UIStroke.Color=K.edge end)
	end
	function self:update(s)
		for key,p in self.passes do
			local owned=s.passes[key]==true
			p.button.Text=owned and "Comprado" or p.price
			K.enable(p.button,p.available and not owned)
		end
	end
	return self
end
return Shop

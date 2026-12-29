local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Data=require(Shared.GameData)
local Config=require(Shared.Config)
local Logic=require(Shared.PlayerLogic)
local Commerce=require(Shared.Commerce)
return function(t)
	t.test("23 entradas únicas en el catálogo y sus respectivas listas",function()
		local count=0
		for _,group in {{Data.GamePassOrder,Data.GamePasses,Config.GAMEPASS_IDS},{Data.ProductOrder,Data.Products,Config.PRODUCT_IDS}} do
			local order,items,ids=table.unpack(group)
			local seen={}
			for _,key in order do
				local id=ids[key]
				t.ok(items[key] and id and id>0 and not seen[id],key)
				seen[id]=key
				count+=1
			end
			for key,id in ids do t.eq(seen[id],key,"id registrado") end
			for key in items do t.ok(table.find(order,key),key) end
		end
		t.eq(count,23,"catálogo")
	end)
	t.test("Cada producto tolera reintento y reconexión sin repetir la concesión",function()
		for _,key in Data.ProductOrder do
			local d=Logic.newData()
			local calls=0
			local function save() calls+=1 return calls==2 end
			t.ok(not Commerce.deliver(d,"test",key,Logic,save),key)
			t.ok(Commerce.deliver(d,"test",key,Logic,save),key)
			local restored=Logic.reconcile(d)
			t.ok(Commerce.deliver(restored,"test",key,Logic,save),key)
			t.eq(calls,2,"guardados")
			t.eq(#restored.receipts,1,"recibos")
		end
	end)
end

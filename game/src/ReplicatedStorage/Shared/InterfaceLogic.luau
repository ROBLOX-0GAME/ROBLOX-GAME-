-- UI-010. Funciones compartidas sin efectos de red.
local Data = require(script.Parent.GameData)
local InterfaceLogic = {}

function InterfaceLogic.stopAngle(current,index)
	local sector = 360/#Data.SpinPrizes
	return current + 5*360 + (-(index-1)*sector-current)%360
end

-- Cada pila aparece exactamente una vez. Cambiar de compañero nunca mueve inventario.
function InterfaceLogic.groups(state)
	local groups,keys = {},{}
	for _,id in Data.PetOrder do
		if (state.pets[id] or 0)>0 then table.insert(groups,{id=id,keys={}}) end
	end
	if #groups==0 then groups[1]={id="common",keys={}} end
	for key,n in state.pieces do if n>0 then table.insert(keys,key) end end
	table.sort(keys)
	for i,key in keys do table.insert(groups[1+(i-1)%#groups].keys,key) end
	return groups
end

-- Una receta por copia nueva. Las copias antiguas nunca reciben piezas inferidas.
function InterfaceLogic.clean(saved,counts,logic)
	local result={}
	if type(saved)~="table" then return result end
	for key,list in saved do
		if counts[key] and type(list)=="table" then
			local id=logic.parseWatchKey(key)
			local valid={}
			for _,recipe in ipairs(list) do
				if #valid>=counts[key] then break end
				if type(recipe)=="string" and #recipe<=40 then
					local info=logic.assemblePreview(id,string.split(recipe,","))
					if info and info.key==key then table.insert(valid,recipe) end
				end
			end
			if #valid>0 then result[key]=valid end
		end
	end
	return result
end

function InterfaceLogic.remember(book,key,recipe)
	book[key]=book[key] or {}
	table.insert(book[key],recipe)
end

function InterfaceLogic.transfer(source,destination,key,amount)
	local list=source[key]
	if not list then return end
	for _=1,math.min(amount,#list) do
		local recipe=table.remove(list)
		if destination then InterfaceLogic.remember(destination,key,recipe) end
	end
	if #list==0 then source[key]=nil end
end

function InterfaceLogic.nextRecipes(data)
	local out={}
	for key,list in data.recipes do
		if (data.watches[key] or 0)>0 then out[key]=list[#list] end
	end
	return out
end

return InterfaceLogic

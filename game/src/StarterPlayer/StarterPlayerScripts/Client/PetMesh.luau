-- Mesh data is shared by the gallery and followers. Keep only live models and a small warm cache.
local assets = game:GetService("AssetService")
local encoding = game:GetService("EncodingService")
local catalog = require(script.Parent.PetCatalog)
local Mesh = {}
local cache = {}
local V, C = Vector3.new, CFrame.new

function Mesh.decode(encoded)
	return encoding:DecompressBuffer(encoding:Base64Decode(buffer.fromstring(encoded)), Enum.CompressionAlgorithm.Zstd)
end

local packs={
	H01=function() return require(script.Parent.PetH01) end,
	H02=function() return require(script.Parent.PetH02) end,
	H03=function() return require(script.Parent.PetH03) end,
	H04=function() return require(script.Parent.PetH04) end,
	H05=function() return require(script.Parent.PetH05) end,
	H06=function() return require(script.Parent.PetH06) end,
	H07=function() return require(script.Parent.PetH07) end,
	H08=function() return require(script.Parent.PetH08) end,
}
local running=0
local function build(key, entry)
	local id = key:sub(1,3)
	local family = catalog.pets[id] and catalog.pets[id].huevo or id
	local data = Mesh.decode(packs[family]()[key])
	local at = 0
	local function byte()
		at += 1
		return buffer.readu8(data,at-1)
	end
	local function index()
		at += 2
		return 1+buffer.readu16(data,at-2)
	end
	local function vector()
		at += 6
		return V(buffer.readi16(data,at-6),buffer.readi16(data,at-4),buffer.readi16(data,at-2))*.0001
	end
	while at < buffer.len(data) do
		local len = byte()
		local name = buffer.readstring(data,at,len)
		at += len
		local pivot = vector()
		local nv,nf,nc = index()-1,index()-1,byte()
		local mesh = assert(assets:CreateEditableMesh(),"Memoria de mallas agotada")
		table.insert(entry.meshes,mesh)
		local colors, verts, normals = {},{},{}
		for i=1,nc do colors[i]=mesh:AddColor(Color3.fromRGB(byte(),byte(),byte()),1) end
		for i=1,nv do
			verts[i]=mesh:AddVertex(vector())
			normals[i]=mesh:AddNormal()
		end
		for _=1,nf do
			local a,b,c,code=index(),index(),index(),byte()
			local face=mesh:AddTriangle(verts[a],verts[b],verts[c])
			local color=colors[code%128+1]
			mesh:SetFaceColors(face,{color,color,color})
			if code>=128 then
				mesh:SetFaceNormals(face,{normals[a],normals[b],normals[c]})
			else
				local normal=mesh:AddNormal()
				mesh:SetFaceNormals(face,{normal,normal,normal})
			end
		end
		mesh:RemoveUnused()
		local center=mesh:GetCenter()
		for _,vertex in verts do mesh:SetPosition(vertex,mesh:GetPosition(vertex)-center) end
		entry.tris += #mesh:GetFaces()
		local fixed=assert(assets:CreateEditableMeshAsync(Content.fromObject(mesh),{FixedSize=true}))
		entry.meshes[#entry.meshes]=fixed
		mesh:Destroy()
		local part=assets:CreateMeshPartAsync(Content.fromObject(fixed),{CollisionFidelity=Enum.CollisionFidelity.Box})
		part.Anchored=true
		part.CanTouch,part.CanCollide,part.CanQuery,part.CastShadow=false,false,false,false
		part.Color=Color3.new(1,1,1)
		part.Material=Enum.Material.SmoothPlastic
		part.Name=name
		part.CFrame=C(pivot+center)
		part:SetAttribute("Pivot",pivot)
		part.Parent=entry.model
	end
	entry.model.WorldPivot=C()
end

local function dispose(entry)
	entry.model:Destroy()
	for _,mesh in entry.meshes do mesh:Destroy() end
end
function Mesh.trim(keep)
	local free={}
	for k,e in cache do
		if e.ready and e.refs==0 then table.insert(free,k) end
	end
	table.sort(free,function(a,b) return cache[a].used>cache[b].used end)
	for i=keep+1,#free do
		local k=free[i]
		dispose(cache[k])
		cache[k]=nil
	end
end
function Mesh.new(id,light)
	local key=id..(light and "Ligero" or "Cerca")
	local e=cache[key]
	if not e then
		Mesh.trim(3)
		e={model=Instance.new("Model"),meshes={},refs=0,tris=0}
		cache[key]=e
		while running>=2 do task.wait() end
		running+=1
		local ok,err=pcall(build,key,e)
		running-=1
		e.used=os.clock()
		if not ok then
			dispose(e)
			cache[key]=nil
			warn("Pets",key,err)
			return
		end
		e.ready=true
	else
		while cache[key]==e and not e.ready do task.wait() end
		if cache[key]~=e then return end
	end
	e.refs+=1
	local model=e.model:Clone()
	model.Name=key
	model:SetAttribute("Tris",e.tris)
	model.Destroying:Once(function()
		e.refs-=1
		e.used=os.clock()
		Mesh.trim(4)
	end)
	return model
end
return Mesh

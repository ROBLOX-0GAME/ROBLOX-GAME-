-- Geometría de Blender expresada en piezas locales de un ViewportFrame.
local collection=require(script.Parent.WatchCollection)
local Assembly={}
local stages={Caja=1,Esfera=2,Calibre=3,Manecillas=4}
function Assembly.build(id)
	local rows=collection[id]
	if not rows then return end
	local model=Instance.new("Model")
	model.Name=id
	local moving={}
	for _,v in rows do
		local group,color,x,y,z,w,h,d,a,cylinder=table.unpack(v)
		local p=Instance.new("Part")
		p.Name=group
		p.Anchored=true
		p.CanCollide=false
		p.CanTouch=false
		p.CanQuery=false
		p.Color=Color3.fromHex(color)
		p.Material=group=="Caja" and Enum.Material.Metal or Enum.Material.SmoothPlastic
		local cf=CFrame.new(-x,y,-z)*CFrame.Angles(0,0,-a)
		if cylinder==1 then
			p.Shape=Enum.PartType.Cylinder
			p.Size=Vector3.new(d,h,w)
			cf*=CFrame.Angles(0,math.pi/2,0)
		else p.Size=Vector3.new(w,h,d) end
		p.CFrame=cf
		p.Parent=model
		table.insert(moving,{p,cf,stages[group]})
	end
	model.WorldPivot=CFrame.identity
	local function animate(age,pivot)
		for _,entry in moving do
			local part,base,step=table.unpack(entry)
			local t=1-math.clamp((age-(step-1)*.105)/.34,0,1)
			local ease=t*t*(3-2*t)
			part.Transparency=t^3
			part.CFrame=pivot*CFrame.new(0,0,-step*.65*ease)*CFrame.Angles(0,0,ease*step*.4)*base
		end
	end
	return model,animate
end
return Assembly

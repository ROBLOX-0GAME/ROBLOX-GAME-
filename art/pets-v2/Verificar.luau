local c=game.StarterPlayer.StarterPlayerScripts.Client:Clone()
local motion=require(c.PetMotion)
local mesh=require(c.PetMesh)
local count,tris,states=0,0,0
local errors={}
for _,h in motion.catalog.eggs do
 local keys=table.clone(h.opciones) table.insert(keys,h.id_arte)
 for _,id in keys do
  for _,lite in {false,true} do
   local m=mesh.new(id,lite)
   if m then
    count+=1 tris+=m:GetAttribute("Tris")
    local pose=motion.bind(m)
    if id:sub(1,1)=="P" then
     local r={joints=pose,info=motion.info(id),phase=0,visual=m}
     for _,k in {"reposo","marcha","equipar","revelar"} do
      motion.pose(r,CFrame.identity,1,k=="marcha",k=="equipar" and .25 or k=="revelar" and .5 or 1,.05,false)
      states+=1
     end
     if not lite then motion.fx(r) if r.emitter.TextureContent.SourceType~=Enum.ContentSourceType.Object then table.insert(errors,id.." mask") end end
    else motion.egg(pose,CFrame.identity,1,1,.3) end
    m:Destroy()
   else table.insert(errors,id..tostring(lite)) end
  end
 end
end
mesh.trim(0)
c:Destroy()
return {count,tris,states,errors}

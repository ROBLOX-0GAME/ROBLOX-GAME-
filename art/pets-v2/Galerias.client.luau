local pl=game.Players.LocalPlayer
local c=pl.PlayerScripts.Client
local s=require(c.PetStage)
local results={}
for i=1,8 do
 local ui,show=s.gallery(i,4)
 local cards=ui:FindFirstChild("Opciones",true)
 local function portraits()
  local n=0
  for _,f in cards:GetChildren() do
   if f:FindFirstChildWhichIsA("Model",true) then n+=1 end
  end
  return n
 end
 local start=time()
 repeat task.wait(.1) until portraits()==6 or time()-start>6
 local l=show("Abrir",true)
 local b=time()
 repeat task.wait(.05) until l:GetAttribute("Finished") or time()-b>6
 local n=0
 for _,o in l:GetDescendants() do if o:IsA("Model") then n+=1 end end
 table.insert(results,{portraits(),n,l:GetAttribute("Finished"),math.round((b-start)*1000)})
 s.cancel()
end
return results

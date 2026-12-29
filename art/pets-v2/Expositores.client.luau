local pl=game.Players.LocalPlayer
local root=pl.Character.HumanoidRootPart
local ids={"brass","silver","gold","cosmic"}
local result={}
for _,id in ids do
 local shell=workspace:FindFirstChild("Huevo_"..id,true).Esmalte
 root.CFrame=shell.CFrame*CFrame.new(0,0,-3.8)*CFrame.Angles(0,math.pi,0)
 task.wait(.55)
 for _,key in ids do
  local p=workspace:FindFirstChild("Huevo_"..key,true).Esmalte.VerHuevo
  assert(p.Enabled==(key==id),key)
 end
 local prompt=shell.VerHuevo
 prompt:InputHoldBegin()
 task.wait(.12)
 prompt:InputHoldEnd()
 task.wait(.3)
 local menu=pl.PlayerGui.BuildAWatchUI.Menu
 local found=false
 for _,o in menu:GetDescendants() do
  if o:IsA("TextLabel") and o.Text:find(prompt.ObjectText,1,true) then found=true end
 end
 result[id]={menu.Visible,found,prompt.ObjectText}
end
return result

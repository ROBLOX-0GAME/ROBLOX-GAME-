-- QA-003. Solo en Server & Clients. Dos clientes responden al mismo reto en red.
local Run=game:GetService("RunService")
if not Run:IsStudio() then return end
local rs=game.ReplicatedStorage
local Logic=require(rs.Shared.PlayerLogic)
local Claim=require(script.Parent.Parent.Services.LootClaim)
local zone=require(rs.Shared.GameData).Zones[1]
local remote=Instance.new("RemoteEvent")
remote.Name="BetaRace"
remote.Parent=rs
local ready,players,received={},{},{}
local round=0
local house={min=-Vector3.one,max=Vector3.one,zoneIndex=1,zone=zone}
local spot,item,profiles
local function start()
	round+=1
	received={}
	item={Parent=house,Position=Vector3.zero}
	spot={item=item,key=Logic.pieceKey("royal",2,4)}
	profiles={}
	for _,p in players do
		profiles[p]=Logic.newData()
		Logic.trainTick(profiles[p],1000)
		remote:FireClient(p,round)
	end
	local expected=round
	task.delay(10,function()
		if expected==round and spot then warn("[QA-003] Tiempo agotado",expected) end
	end)
end
remote.OnServerEvent:Connect(function(player,id)
	if id==0 then
		if ready[player] or #players>=2 then return end
		ready[player]=true
		table.insert(players,player)
		if #players==2 then start() end
		return
	end
	if not spot or id~=round or not profiles[player] or received[player] then return end
	received[player]=true
	Claim.take(house,spot,item,profiles[player],Vector3.zero,round%2==1,.99)
	if not (received[players[1]] and received[players[2]]) then return end
	local total=0
	for _,d in profiles do
		total+=Logic.depositLoot(d)
		assert(Logic.depositLoot(d)==0,"Depósito repetido")
	end
	assert(total==round%2,"Cantidad incorrecta")
	spot=nil
	if round<10 then task.defer(start) else
		print("[QA-003] 10/10 rondas de red, dos clientes y cinco entregas")
		remote:Destroy()
	end
end)

-- QA-003. Solo en Server & Clients. Dos clientes responden al mismo reto en red.
local Run=game:GetService("RunService")
if not Run:IsStudio() then return end
local test=game:GetService("StudioTestService")
local ok,args=pcall(function() return test:GetTestArgs() end)
local automated=ok and args=="QA003"
local phase="esperando clientes"
if automated then task.delay(105,function() test:EndTest("timeout: "..phase) end) end
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Logic=require(ReplicatedStorage.Shared.PlayerLogic)
local Claim=require(script.Parent.Parent.Services.LootClaim)
local zone=require(ReplicatedStorage.Shared.GameData).Zones[1]
local remote=Instance.new("RemoteEvent")
remote.Name="BetaRace"
remote.Parent=ReplicatedStorage
local ready,players,received={},{},{}
local reports={}
local round=0
local house={min=-Vector3.one,max=Vector3.one,zoneIndex=1,zone=zone}
local spot,item,profiles
local function start()
	round+=1
	phase="ronda "..round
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
		phase="clientes "..#players
		if #players==2 then start() end
		return
	end
	if automated and id=="visible" and ready[player] and round==10 then
		reports[player]=true
		phase="primera réplica"
		if reports[players[1]] and reports[players[2]] then
			local departing=players[2]
			game.Players.PlayerRemoving:Connect(function(p)
				if p~=departing then return end
				task.wait(1)
				if players[1].Parent and not departing.Parent then
					test:EndTest("QA003: 10/10, 5 depósitos, 2 réplicas VIP y mascota, salida de cliente")
				end
			end)
			phase="salida"
			remote:FireClient(departing,"leave")
		end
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
		if not automated then remote:Destroy() return end
		-- Solo en la sesión automática aislada. Las cuentas reales no se modifican.
		local services=script.Parent.Parent.Services
		local data=require(services.DataService)
		local pets=require(services.PetService)
		local petId=require(ReplicatedStorage.Shared.GameData).PetOrder[1]
		phase="preparando mascotas"
		task.wait(5)
		for _,p in players do
			local character=p.Character or p.CharacterAdded:Wait()
			character:WaitForChild("HumanoidRootPart",15)
			local d=data.get(p)
			assert(d and not data.canSave(p),"Se requiere un perfil temporal")
			d.pets[petId]=1
			d.equipped[petId]=1
			pets.refresh(p)
			p:SetAttribute("VIP",true)
		end
		phase="réplicas"
		remote:FireAllClients("inspect")
	end
end)

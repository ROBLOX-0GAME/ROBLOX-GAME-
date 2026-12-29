-- Canales locales. Los IDs ausentes no generan solicitudes ni esperas.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Config=require(Shared.Config)
local Logic=require(Shared.PlayerLogic)
local player=game.Players.LocalPlayer
local audio={}
local cues={"comun","poco_comun","raro","epico","legendario","mitico","divino","celestial","cosmico","eterno","ancestral","atemporal"}
local rarity=require(Shared.GameData).RarityIndex
function audio.reward(result,play)
	local info=result.watchKey and Logic.watchInfo(result.watchKey)
	if not info then return end
	local cue=cues[rarity[info.rarityName]]
	if cue then play("armar_"..cue) end
	if info.perfect then task.delay(.45,play,"reloj_perfecto") end
end
function audio.start()
	local tracks={}
	for name,id in Config.MUSIC_IDS do
		if id<=0 then continue end
		local sound=Instance.new("Sound")
		sound.Name="mus_"..name
		sound.Volume=0
		sound.SoundId="rbxassetid://"..id
		sound.Looped=true
		sound.Parent=game:GetService("SoundService")
		tracks[name]=sound
	end
	if not next(tracks) then return end
	task.spawn(function()
		while script.Parent do
			local target=tracks.base
			local map=workspace:FindFirstChild("Mapa")
			local owners=map and map:FindFirstChild("Duenos")
			if owners and tracks.persecucion then
				for _,owner in owners:GetChildren() do
					if owner:GetAttribute("Objetivo")==player.UserId then target=tracks.persecucion break end
				end
			end
			for _,track in tracks do
				if target==track then
					if not track.IsPlaying then track:Resume() if not track.IsPlaying then track:Play() end end
					track.Volume=math.min(.23,track.Volume+.04)
				else
					track.Volume=math.max(0,track.Volume-.04)
					if track.Volume==0 and track.IsPlaying then track:Pause() end
				end
			end
			task.wait(.12)
		end
		for _,track in tracks do track:Destroy() end
	end)
end
return audio

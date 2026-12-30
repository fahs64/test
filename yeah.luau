local war = "https://github.com/fahs64/test/raw/refs/heads/main/War%20Without%20Reason%20but%20only%20the%20drums.mp3"

pcall(function() delfile("NoReason.mp3") end)

local suc, http = pcall(function()
	return game:HttpGet(war)
end)

if suc and http then
	pcall(function() writefile("NoReason.mp3", http) end)
end

function playfile(name, volume, pitch)
	if not Https[name] then warn(name) end
	local s = Instance.new("Sound", workspace)
	s.Name = name
	s.PlaybackSpeed = pitch or 1
	s.Volume = volume or 1
	s.SoundId = getcustomasset(name)
	s:Play()
end

playfile("NoReason.mp3", 1.5, 1)
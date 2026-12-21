--!strict
-- Penyimpanan data pemain (placeholder). TODO (fase P1): ganti dengan DataStore/ProfileService
-- dengan session locking, retry, dan versi skema. Reward dan inventori hanya dihitung server.

local Players = game:GetService("Players")

local SCHEMA_VERSION = 1

export type PlayerData = {
	Version: number,
	Coins: number,
	Xp: number,
	Level: number,
	OwnedVehicles: { string },
}

local DataService = {}

local profiles: { [Player]: PlayerData } = {}

local function defaultData(): PlayerData
	return {
		Version = SCHEMA_VERSION,
		Coins = 0,
		Xp = 0,
		Level = 1,
		OwnedVehicles = { "bicycle" },
	}
end

function DataService.get(player: Player): PlayerData?
	return profiles[player]
end

function DataService.Init()
	Players.PlayerAdded:Connect(function(player)
		profiles[player] = defaultData()
	end)
	Players.PlayerRemoving:Connect(function(player)
		profiles[player] = nil
	end)
end

function DataService.Start()
	for _, player in Players:GetPlayers() do
		if not profiles[player] then
			profiles[player] = defaultData()
		end
	end
end

return DataService

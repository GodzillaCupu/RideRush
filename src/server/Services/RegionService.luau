--!strict
-- Deteksi negara dan bahasa pemain saat join, lalu tentukan region awal (Home Region).
-- Negara dibaca lewat API resmi Roblox (LocalizationService), bukan alamat IP kita.
-- Hasil disimpan sebagai Attribute pemain: HomeRegion, Language, CountryCode.
-- Pemain boleh mengganti bahasa/region di Pengaturan (TODO: remote tervalidasi di server).

local Players = game:GetService("Players")
local LocalizationService = game:GetService("LocalizationService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local Regions = require(Shared:WaitForChild("Config"):WaitForChild("Regions"))
local Localization = require(Shared:WaitForChild("Localization"))

local RegionService = {}

local function detect(player: Player)
	local countryCode: string? = nil
	local ok, result = pcall(function()
		return LocalizationService:GetCountryRegionForPlayerAsync(player)
	end)
	if ok and type(result) == "string" and result ~= "" then
		countryCode = result
	else
		warn(`[RideRush] Gagal membaca negara untuk {player.Name}; memakai region default.`)
	end

	if not player.Parent then
		return
	end

	local region = Regions.homeForCountry(countryCode)
	local language = Localization.resolve(player.LocaleId, nil)

	player:SetAttribute("CountryCode", countryCode or "")
	player:SetAttribute("HomeRegion", region.Id)
	player:SetAttribute("Language", language)
end

function RegionService.getHomeRegion(player: Player): string
	local value = player:GetAttribute("HomeRegion")
	if type(value) == "string" and value ~= "" then
		return value
	end
	return Regions.DefaultRegion
end

function RegionService.Init()
	Players.PlayerAdded:Connect(function(player)
		task.spawn(detect, player)
	end)
end

function RegionService.Start()
	for _, player in Players:GetPlayers() do
		if player:GetAttribute("HomeRegion") == nil then
			task.spawn(detect, player)
		end
	end
end

return RegionService

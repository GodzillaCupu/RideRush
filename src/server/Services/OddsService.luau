--!strict
-- Memastikan odds gacha valid saat server mulai (total harus 100%).
-- Gacha berbayar tidak boleh aktif jika validasi gagal. Lihat kebijakan Paid Random Items.

local Rarity = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Config"):WaitForChild("Rarity"))

local OddsService = {}

OddsService.GachaEnabled = false

function OddsService.Init()
	if Rarity.validateOdds() then
		OddsService.GachaEnabled = true
	else
		warn(`[RideRush] Odds gacha tidak berjumlah 100% (total {Rarity.totalOdds()}). Gacha dinonaktifkan.`)
	end
end

return OddsService

--!strict
-- Rarity & odds gacha. SEMUA odds harus tampil ke pemain sebelum membeli (kebijakan Paid Random Items).
-- Total persentase wajib tepat 100. Nilai di bawah adalah placeholder; tuning saat playtest.

export type RarityId = "Common" | "Rare" | "Epic" | "Legendary" | "Custom"

local Rarity = {}

Rarity.Order = { "Common", "Rare", "Epic", "Legendary", "Custom" } :: { RarityId }

-- Custom tidak keluar dari gacha (dibuat pemain / event), jadi tidak ada di tabel odds.
Rarity.GachaOdds = {
	Common = 60,
	Rare = 28,
	Epic = 10,
	Legendary = 2,
} :: { [string]: number }

-- Menjumlah odds; dipakai untuk validasi (tes dan saat server mulai).
function Rarity.totalOdds(): number
	local total = 0
	for _, percent in Rarity.GachaOdds do
		total += percent
	end
	return total
end

function Rarity.validateOdds(): boolean
	-- Toleransi kecil untuk angka desimal.
	return math.abs(Rarity.totalOdds() - 100) < 1e-6
end

return Rarity

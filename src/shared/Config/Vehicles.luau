--!strict
-- Data kendaraan (placeholder, tuning saat playtest). Lihat GDD bagian 6.1.
-- Aturan tema: hanya kendaraan penumpang kecil. TIDAK ada bus, trem, atau kereta.
-- Region mengacu ke Config/Regions. Kendaraan region yang belum rilis tidak ditampilkan di toko.

export type VehicleStats = {
	Speed: number,
	Accel: number,
	Handling: number,
	Capacity: number,
	Durability: number,
	Fuel: number,
}

export type VehicleKind = "Pedal" | "Electric" | "Motorbike" | "ThreeWheeler" | "Car" | "Heritage"

export type VehicleDef = {
	Id: string,
	NameKey: string, -- kunci terjemahan (Localization), bukan teks mentah
	Region: string, -- id region asal
	Kind: VehicleKind,
	Tier: number,
	UnlockLevel: number,
	Price: number, -- Koin; 0 = gratis
	Stats: VehicleStats,
}

local function stats(speed: number, accel: number, handling: number, capacity: number, durability: number, fuel: number): VehicleStats
	return {
		Speed = speed,
		Accel = accel,
		Handling = handling,
		Capacity = capacity,
		Durability = durability,
		Fuel = fuel,
	}
end

local Vehicles: { VehicleDef } = {
	-- Jakarta / Indonesia (v1.0)
	{ Id = "bicycle", NameKey = "vehicle.bicycle", Region = "jakarta", Kind = "Pedal", Tier = 1, UnlockLevel = 1, Price = 0, Stats = stats(20, 10, 12, 1, 60, 100) },
	{ Id = "e_scooter", NameKey = "vehicle.e_scooter", Region = "jakarta", Kind = "Electric", Tier = 2, UnlockLevel = 3, Price = 500, Stats = stats(28, 14, 14, 1, 70, 120) },
	{ Id = "becak", NameKey = "vehicle.becak", Region = "jakarta", Kind = "Pedal", Tier = 2, UnlockLevel = 4, Price = 800, Stats = stats(16, 8, 10, 2, 80, 100) },
	{ Id = "bebek", NameKey = "vehicle.bebek", Region = "jakarta", Kind = "Motorbike", Tier = 3, UnlockLevel = 6, Price = 2500, Stats = stats(38, 18, 16, 1, 90, 150) },
	{ Id = "bajaj", NameKey = "vehicle.bajaj", Region = "jakarta", Kind = "ThreeWheeler", Tier = 3, UnlockLevel = 8, Price = 4000, Stats = stats(32, 14, 12, 2, 110, 160) },
	{ Id = "matic", NameKey = "vehicle.matic", Region = "jakarta", Kind = "Motorbike", Tier = 4, UnlockLevel = 12, Price = 12000, Stats = stats(48, 22, 18, 1, 100, 180) },
	{ Id = "sedan", NameKey = "vehicle.sedan", Region = "jakarta", Kind = "Car", Tier = 5, UnlockLevel = 18, Price = 45000, Stats = stats(55, 20, 14, 3, 160, 250) },
	{ Id = "ev_car", NameKey = "vehicle.ev_car", Region = "jakarta", Kind = "Car", Tier = 5, UnlockLevel = 22, Price = 80000, Stats = stats(60, 26, 15, 3, 150, 300) },

	-- England (World Tour 1)
	{ Id = "black_cab", NameKey = "vehicle.black_cab", Region = "england", Kind = "Car", Tier = 4, UnlockLevel = 1, Price = 0, Stats = stats(46, 18, 14, 3, 170, 240) },
	{ Id = "minicab", NameKey = "vehicle.minicab", Region = "england", Kind = "Car", Tier = 3, UnlockLevel = 5, Price = 9000, Stats = stats(42, 18, 16, 3, 130, 200) },
	{ Id = "pedicab_uk", NameKey = "vehicle.pedicab_uk", Region = "england", Kind = "Pedal", Tier = 2, UnlockLevel = 3, Price = 900, Stats = stats(18, 9, 11, 2, 80, 100) },
	{ Id = "bike_hire", NameKey = "vehicle.bike_hire", Region = "england", Kind = "Pedal", Tier = 1, UnlockLevel = 1, Price = 0, Stats = stats(21, 10, 12, 1, 60, 100) },
	{ Id = "horse_carriage", NameKey = "vehicle.horse_carriage", Region = "england", Kind = "Heritage", Tier = 3, UnlockLevel = 10, Price = 15000, Stats = stats(22, 8, 9, 3, 140, 200) },
	{ Id = "ev_cab", NameKey = "vehicle.ev_cab", Region = "england", Kind = "Electric", Tier = 5, UnlockLevel = 16, Price = 60000, Stats = stats(52, 24, 15, 3, 160, 300) },
	{ Id = "classic_cab", NameKey = "vehicle.classic_cab", Region = "england", Kind = "Heritage", Tier = 5, UnlockLevel = 20, Price = 90000, Stats = stats(44, 16, 12, 3, 180, 220) },

	-- Thailand (World Tour 2)
	{ Id = "samlor", NameKey = "vehicle.samlor", Region = "thailand", Kind = "Pedal", Tier = 1, UnlockLevel = 1, Price = 0, Stats = stats(19, 9, 11, 2, 70, 100) },
	{ Id = "tuk_tuk", NameKey = "vehicle.tuk_tuk", Region = "thailand", Kind = "ThreeWheeler", Tier = 3, UnlockLevel = 1, Price = 0, Stats = stats(34, 15, 13, 3, 110, 170) },
	{ Id = "moto_taxi_th", NameKey = "vehicle.moto_taxi_th", Region = "thailand", Kind = "Motorbike", Tier = 3, UnlockLevel = 6, Price = 3000, Stats = stats(40, 19, 17, 1, 90, 150) },
	{ Id = "ev_tuk_tuk", NameKey = "vehicle.ev_tuk_tuk", Region = "thailand", Kind = "Electric", Tier = 4, UnlockLevel = 12, Price = 14000, Stats = stats(40, 20, 14, 3, 120, 260) },
	{ Id = "taxi_th", NameKey = "vehicle.taxi_th", Region = "thailand", Kind = "Car", Tier = 4, UnlockLevel = 16, Price = 38000, Stats = stats(50, 20, 14, 3, 150, 240) },

	-- Jepang (World Tour 3)
	{ Id = "e_bike_jp", NameKey = "vehicle.e_bike_jp", Region = "japan", Kind = "Electric", Tier = 2, UnlockLevel = 1, Price = 0, Stats = stats(26, 13, 15, 1, 70, 120) },
	{ Id = "jinrikisha", NameKey = "vehicle.jinrikisha", Region = "japan", Kind = "Heritage", Tier = 2, UnlockLevel = 5, Price = 2000, Stats = stats(17, 8, 12, 2, 90, 110) },
	{ Id = "kei_car", NameKey = "vehicle.kei_car", Region = "japan", Kind = "Car", Tier = 3, UnlockLevel = 8, Price = 10000, Stats = stats(42, 17, 17, 2, 120, 200) },
	{ Id = "taxi_jp", NameKey = "vehicle.taxi_jp", Region = "japan", Kind = "Car", Tier = 4, UnlockLevel = 1, Price = 0, Stats = stats(48, 19, 16, 3, 150, 240) },

	-- India (World Tour 4)
	{ Id = "cycle_rickshaw", NameKey = "vehicle.cycle_rickshaw", Region = "india", Kind = "Pedal", Tier = 1, UnlockLevel = 1, Price = 0, Stats = stats(18, 9, 10, 2, 75, 100) },
	{ Id = "e_rickshaw", NameKey = "vehicle.e_rickshaw", Region = "india", Kind = "ThreeWheeler", Tier = 2, UnlockLevel = 4, Price = 1500, Stats = stats(26, 13, 11, 3, 100, 150) },
	{ Id = "auto_rickshaw", NameKey = "vehicle.auto_rickshaw", Region = "india", Kind = "ThreeWheeler", Tier = 3, UnlockLevel = 8, Price = 6000, Stats = stats(36, 16, 13, 3, 120, 170) },
	{ Id = "bike_taxi_in", NameKey = "vehicle.bike_taxi_in", Region = "india", Kind = "Motorbike", Tier = 3, UnlockLevel = 10, Price = 5000, Stats = stats(40, 19, 17, 1, 90, 150) },
	{ Id = "classic_taxi_in", NameKey = "vehicle.classic_taxi_in", Region = "india", Kind = "Heritage", Tier = 5, UnlockLevel = 18, Price = 70000, Stats = stats(44, 16, 12, 3, 170, 230) },
}

return Vehicles

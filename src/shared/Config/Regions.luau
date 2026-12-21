--!strict
-- Region game dan pemetaan negara/bahasa. Lihat GDD bagian 4.7 dan 6.5.
-- Released = false berarti region belum bisa dimasuki; pemain diarahkan ke DEFAULT_REGION.

export type RegionDef = {
	Id: string,
	NameKey: string,
	City: string, -- kota utama (placeholder, boleh berubah)
	CountryCodes: { string }, -- kode negara ISO-2 huruf besar
	Language: string, -- kode bahasa utama region
	Released: boolean,
	Order: number, -- urutan rilis World Tour (0 = region awal)
}

local DEFAULT_REGION = "jakarta"

local Regions: { RegionDef } = {
	{ Id = "jakarta", NameKey = "region.jakarta", City = "Jakarta", CountryCodes = { "ID" }, Language = "id", Released = true, Order = 0 },
	{ Id = "england", NameKey = "region.england", City = "London", CountryCodes = { "GB" }, Language = "en", Released = false, Order = 1 },
	{ Id = "thailand", NameKey = "region.thailand", City = "Bangkok", CountryCodes = { "TH" }, Language = "th", Released = false, Order = 2 },
	{ Id = "japan", NameKey = "region.japan", City = "Tokyo", CountryCodes = { "JP" }, Language = "ja", Released = false, Order = 3 },
	{ Id = "india", NameKey = "region.india", City = "Mumbai", CountryCodes = { "IN" }, Language = "hi", Released = false, Order = 4 },
}

local RegionsModule = {}

RegionsModule.List = Regions
RegionsModule.DefaultRegion = DEFAULT_REGION

function RegionsModule.get(id: string): RegionDef?
	for _, region in Regions do
		if region.Id == id then
			return region
		end
	end
	return nil
end

-- Region awal untuk kode negara. Hanya region yang sudah rilis; selain itu DEFAULT_REGION.
function RegionsModule.homeForCountry(countryCode: string?): RegionDef
	if countryCode then
		local upper = string.upper(countryCode)
		for _, region in Regions do
			if region.Released and table.find(region.CountryCodes, upper) then
				return region
			end
		end
	end
	return RegionsModule.get(DEFAULT_REGION) :: RegionDef
end

return RegionsModule

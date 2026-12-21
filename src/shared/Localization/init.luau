--!strict
-- Alih bahasa. Semua teks yang terlihat pemain WAJIB lewat kunci (key), bukan string literal.
-- Bahasa sumber: Indonesia ("id"). Urutan fallback: bahasa pemain -> Inggris -> Indonesia.
-- v1.0: hanya "id" yang aktif. Bahasa lain diaktifkan saat region/terjemahannya siap.

export type LanguageCode = "id" | "en" | "th" | "ja" | "hi"
type Dictionary = { [string]: string }

local Localization = {}

Localization.SourceLanguage = "id" :: LanguageCode

-- Bahasa yang sudah aktif untuk pemain. Ubah true saat terjemahan sudah ditinjau.
Localization.Released = {
	id = true,
	en = false,
	th = false,
	ja = false,
	hi = false,
} :: { [string]: boolean }

local KNOWN: { [string]: LanguageCode } = {
	id = "id",
	en = "en",
	th = "th",
	ja = "ja",
	hi = "hi",
}

local cache: { [string]: Dictionary? } = {}

local function load(language: string): Dictionary?
	if cache[language] ~= nil then
		return cache[language]
	end
	local locales = script:FindFirstChild("Locales")
	local moduleScript = locales and locales:FindFirstChild(language)
	if moduleScript and moduleScript:IsA("ModuleScript") then
		local ok, dictionary = pcall(require, moduleScript)
		if ok and type(dictionary) == "table" then
			cache[language] = dictionary :: Dictionary
			return cache[language]
		end
	end
	return nil
end

-- "id-id" -> "id", "en_US" -> "en", "ja-jp" -> "ja"; nil jika tidak dikenal.
function Localization.languageFromLocaleId(localeId: string?): LanguageCode?
	if not localeId or localeId == "" then
		return nil
	end
	local prefix = string.lower(string.match(localeId, "^[%a]+") or "")
	return KNOWN[prefix]
end

-- Bahasa efektif: pakai bahasa pemain jika aktif, selain itu bahasa sumber.
function Localization.resolve(localeId: string?, preferred: string?): LanguageCode
	local candidate = (preferred and KNOWN[preferred]) or Localization.languageFromLocaleId(localeId)
	if candidate and Localization.Released[candidate] then
		return candidate
	end
	return Localization.SourceLanguage
end

local function format(template: string, args: { [string]: any }?): string
	if not args then
		return template
	end
	return (string.gsub(template, "{(%w+)}", function(name)
		local value = args[name]
		if value == nil then
			return "{" .. name .. "}"
		end
		return tostring(value)
	end))
end

-- Terjemahan untuk key. Fallback: bahasa -> en -> id -> key itu sendiri.
function Localization.t(language: string, key: string, args: { [string]: any }?): string
	local chain = { language, "en", Localization.SourceLanguage }
	for _, code in chain do
		local dictionary = load(code)
		local value = dictionary and dictionary[key]
		if value then
			return format(value, args)
		end
	end
	return key
end

-- Kunci yang ada di bahasa sumber tapi belum ada di bahasa target (untuk cek sebelum rilis).
function Localization.missingKeys(language: string): { string }
	local source = load(Localization.SourceLanguage)
	local target = load(language)
	local missing = {}
	if source then
		for key in source do
			if not target or target[key] == nil then
				table.insert(missing, key)
			end
		end
	end
	table.sort(missing)
	return missing
end

return Localization

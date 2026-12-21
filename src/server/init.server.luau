--!strict
-- Entry point server. Memuat semua layanan di folder Services lalu memanggil Init() kemudian Start().

local Services = script:WaitForChild("Services")

local loaded: { { Init: (() -> ())?, Start: (() -> ())?, Name: string } } = {}

for _, moduleScript in Services:GetChildren() do
	if moduleScript:IsA("ModuleScript") then
		local ok, service = pcall(require, moduleScript)
		if ok then
			table.insert(loaded, { Init = service.Init, Start = service.Start, Name = moduleScript.Name })
		else
			warn(`[RideRush] Gagal memuat layanan {moduleScript.Name}: {service}`)
		end
	end
end

for _, service in loaded do
	if service.Init then
		service.Init()
	end
end

for _, service in loaded do
	if service.Start then
		task.spawn(service.Start)
	end
end

print(`[RideRush] Server siap ({#loaded} layanan).`)

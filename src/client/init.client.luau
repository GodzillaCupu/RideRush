--!strict
-- Entry point client. Controller dimuat dari folder Controllers.

local Controllers = script:WaitForChild("Controllers")

for _, moduleScript in Controllers:GetChildren() do
	if moduleScript:IsA("ModuleScript") then
		local ok, controller = pcall(require, moduleScript)
		if ok and type(controller) == "table" and controller.Start then
			task.spawn(controller.Start)
		elseif not ok then
			warn(`[RideRush] Gagal memuat controller {moduleScript.Name}: {controller}`)
		end
	end
end

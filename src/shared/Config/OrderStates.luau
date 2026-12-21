--!strict
-- Status order (lihat GDD bagian 3.1). Server adalah otoritas atas transisi status.

export type OrderState = "Waiting" | "Accepted" | "ToPickup" | "PickedUp" | "ToDropoff" | "Completed" | "Cancelled"

local OrderStates = {
	Waiting = "Waiting" :: OrderState, -- mencari penumpang
	Accepted = "Accepted" :: OrderState, -- dapat penumpang
	ToPickup = "ToPickup" :: OrderState, -- menjemput
	PickedUp = "PickedUp" :: OrderState, -- penumpang naik
	ToDropoff = "ToDropoff" :: OrderState, -- mengantar
	Completed = "Completed" :: OrderState, -- drop + reward
	Cancelled = "Cancelled" :: OrderState,
}

-- Transisi yang sah. Tolak transisi lain di server.
OrderStates.Transitions = {
	Waiting = { "Accepted", "Cancelled" },
	Accepted = { "ToPickup", "Cancelled" },
	ToPickup = { "PickedUp", "Cancelled" },
	PickedUp = { "ToDropoff", "Cancelled" },
	ToDropoff = { "Completed", "Cancelled" },
	Completed = {},
	Cancelled = {},
} :: { [string]: { string } }

function OrderStates.canTransition(from: OrderState, to: OrderState): boolean
	local allowed = OrderStates.Transitions[from]
	if not allowed then
		return false
	end
	return table.find(allowed, to) ~= nil
end

return OrderStates

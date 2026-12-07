local addon = CreateFrame("Frame")

local IsAddOnLoaded = C_AddOns and C_AddOns.IsAddOnLoaded or IsAddOnLoaded

local function OnEvent(self, event)
	if event == "LOOT_CLOSED" then
		self:RegisterEvent("LOOT_READY")
		return
	end

	self:UnregisterEvent("LOOT_READY")
	if GetCVarBool("autoLootDefault") == IsModifiedClick("AUTOLOOTTOGGLE") then
		return
	end

	for i = GetNumLootItems(), 1, -1 do
		LootSlot(i)
	end
end

local function OnEventTSM(self, event)
	if event == "LOOT_READY" and TSMDestroyBtn and TSMDestroyBtn:IsShown() and TSMDestroyBtn:GetButtonState() == "DISABLED" then
		self:UnregisterEvent("LOOT_READY")
		return
	end
	OnEvent(self, event)
end

addon:RegisterEvent("LOOT_READY")
addon:RegisterEvent("LOOT_CLOSED")
addon:SetScript("OnEvent", IsAddOnLoaded("TradeSkillMaster") and OnEventTSM or OnEvent)

-- Track Switch
-- Switches minimap tracking between Find Herbs and Find Minerals every few seconds, so both kinds of node show up.
--
-- Each switch triggers the global cooldown, so it only switches while traveling (moving or mounted), out of combat,
-- not casting or gathering, alive, with no attackable target, and only when the character knows both. If the client refuses the switch (some clients only allow tracking changes from a key press
-- or click), it says so once and stops.
--
--   /ts            show status and the tracking list
--   /ts on | off   start or stop switching (saved per character)
--   /ts <seconds>  set the interval (1 to 60, default 7)
local addonName, ns = ...

TrackSwitchDB = TrackSwitchDB or {}

local HERBS, MINERALS = 2383, 2580 -- spell IDs of Find Herbs and Find Minerals
local NAMES = { [HERBS] = "Find Herbs", [MINERALS] = "Find Minerals" }
local DEFAULT_INTERVAL = 7

local function say(msg) print("|cff33ff99Track Switch|r: " .. msg) end

local function trackingInfo(i) return C_Minimap.GetTrackingInfo(i) end
local function numTracking() return C_Minimap.GetNumTrackingTypes() or 0 end
local function setTracking(i, on) return C_Minimap.SetTracking(i, on) end

-- The tracking-list index and active state of Find Herbs and Find Minerals, matched by spell ID or, failing that, by name.
local function findBoth()
	local found = {}
	for i = 1, numTracking() do
		local info = trackingInfo(i)
		if info then
			for id, name in pairs(NAMES) do
				if info.spellID == id or info.name == name then found[id] = { index = i, active = info.active and true or false } end
			end
		end
	end
	return found[HERBS], found[MINERALS]
end

-- Why switching should wait this tick, or nil when it is fine to switch.
-- Each switch casts a tracking spell, which starts the global cooldown, so it only switches when that cannot get in
-- the way: while traveling (moving or mounted) and with no attackable target (a target usually means a pull is next).
local function busy()
	if InCombatLockdown() or UnitAffectingCombat("player") then return "in combat" end
	if UnitIsDeadOrGhost("player") then return "dead" end
	if UnitCastingInfo("player") or UnitChannelInfo("player") then return "casting" end
	if not (IsMounted() or (GetUnitSpeed("player") or 0) > 0) then return "standing still" end
	if UnitExists("target") and UnitCanAttack("player", "target") and not UnitIsDead("target") then return "an enemy is targeted" end
	return nil
end

local blocked = false -- the client refused a switch: stop trying until /reload

local ticker
local function stop()
	if ticker then ticker:Cancel(); ticker = nil end
end

local function switch()
	if blocked then return end
	local herbs, minerals = findBoth()
	if not (herbs and minerals) then return end -- needs both professions
	if busy() then return end
	local to, from = herbs, minerals
	if herbs.active then to, from = minerals, herbs end
	local ok, err = pcall(setTracking, to.index, true)
	if not ok then
		blocked = true
		stop()
		say("the client refused the switch, so switching is stopped: " .. tostring(err))
		return
	end
	-- Clients that allow several kinds of tracking at once leave the other one on: turn it off.
	if from.active then pcall(setTracking, from.index, false) end
end

local function start()
	stop()
	if blocked or not TrackSwitchDB.enabled then return end
	ticker = C_Timer.NewTicker(TrackSwitchDB.interval or DEFAULT_INTERVAL, switch)
end

local function status()
	local herbs, minerals = findBoth()
	say(("%s, every %d seconds%s."):format(TrackSwitchDB.enabled and "on" or "off", TrackSwitchDB.interval or DEFAULT_INTERVAL,
		blocked and " (stopped: the client refused a switch; /reload to retry)" or ""))
	if not (herbs and minerals) then say("this character needs both Find Herbs and Find Minerals; it has " ..
		(herbs and "Find Herbs" or minerals and "Find Minerals" or "neither") .. ".") end
	for i = 1, numTracking() do
		local info = trackingInfo(i)
		if info then print(("  %d. %s%s (spell %s)"):format(i, tostring(info.name), info.active and " |cff00ff00[on]|r" or "", tostring(info.spellID))) end
	end
end

-- A protected call from this addon shows up as ADDON_ACTION_BLOCKED or ADDON_ACTION_FORBIDDEN instead of an error.
local frame = CreateFrame("Frame")
frame:RegisterEvent("ADDON_LOADED")
frame:RegisterEvent("ADDON_ACTION_BLOCKED")
frame:RegisterEvent("ADDON_ACTION_FORBIDDEN")
frame:SetScript("OnEvent", function(_, event, arg1, arg2)
	if event == "ADDON_LOADED" and arg1 == addonName then
		if TrackSwitchDB.enabled == nil then TrackSwitchDB.enabled = true end
		-- 3 was the first default, saved on every character that loaded it: move those to the new default.
		if TrackSwitchDB.interval == nil or TrackSwitchDB.interval == 3 then TrackSwitchDB.interval = DEFAULT_INTERVAL end
		start()
	elseif (event == "ADDON_ACTION_BLOCKED" or event == "ADDON_ACTION_FORBIDDEN") and arg1 == addonName then
		blocked = true
		stop()
		say("the client blocked " .. tostring(arg2) .. ", so switching is stopped.")
	end
end)

SLASH_TRACKSWITCH1 = "/ts"
SLASH_TRACKSWITCH2 = "/trackswitch"
SlashCmdList["TRACKSWITCH"] = function(msg)
	msg = (msg or ""):lower():match("^%s*(.-)%s*$")
	local seconds = tonumber(msg)
	if msg == "on" then
		TrackSwitchDB.enabled = true; start(); say("on.")
	elseif msg == "off" then
		TrackSwitchDB.enabled = false; stop(); say("off.")
	elseif seconds then
		TrackSwitchDB.interval = math.max(1, math.min(60, math.floor(seconds)))
		start(); say(("every %d seconds."):format(TrackSwitchDB.interval))
	else
		status()
	end
end

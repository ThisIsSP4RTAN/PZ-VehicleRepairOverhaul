require "ISUI/ISInventoryPaneContextMenu"
local VRO = require "VRO/Core"

-- Names must match the Fixing entry names exactly.
-- These are ALWAYS hidden, regardless of sandbox option.
local HIDE_BY_NAME = {
    "Fix Gas Tank Welding",
    "Fix Trailer Welding",
    "Fix Trunk Welding",
    "Fix Hood Welding",
    "Fix Hood",
    "Fix Trunk Lid Welding",
    "Fix Trunk Lid",
    "Fix Door Welding",
    "Fix Glove box",
    "Fix Car seat",
    "Fix DAMN Trunk Welding",
    "Fix Custom Trunks Welding",
    "Fix Trailer Hitch Welding",
    "Fix Hard Removable Roofs",
    "Fix Canvas Roof Sewing",
    "Fix Canvas Roof",
    "Fix Hard Roof Welding",
    "Fix Hard Roof",
    "Fix Bumper Bar Welding",
    "Fix Bumper Bar",
    "Fix Fender Skirt Welding",
    "Fix Fender Skirt",
    "Fix Side Step Welding",
    "Fix Side Step",
    "Fix Roll Bars Welding",
    "Fix Fog Lights",
    "Fix Fog Lights Welding",
    "Fix H3 Armor",
    "Fix H3 Armor Welding",
    "Fix H3 Body",
    "Fix H3 Body Welding",
    "Fix H3 Gas Tank and Muffler Welding",
    "Fix H3 Run-Flat Tire",
    "Fix H3 Seats",
    "Fix H3 Tire Chains",
    "Fix Hard Bed Cap",
    "Fix IKATorino Hood",
    "Fix IKATorino Hood Welding",
    "Fix IKATorino Trunk Lid",
    "Fix IKATorino Trunk Lid Welding",
    "Fix Light Bar Electronics",
    "Fix Moto Gas Tank Welding",
    "Fix Moto Muffler Welding",
    "Fix Moto seat",
    "Fix Soft Bed Cap",
    "Fix Soft Bed Cap Sewing",
    "Fix Storage Tank Welding",
    "Fix Taxi Topper",
    "Fix USMIL Seat",
    "Fix USMIL Seat 1",
    "Fix citroen2CV Hood",
    "Fix citroen2CV Hood Welding",
    "Fix citroen2CV Trunk Lid",
    "Fix citroen2CV Trunk Lid Welding",
    "Fix fiat600 Hood",
    "Fix fiat600 Hood Welding",
    "Fix fiat600 Trunk Lid",
    "Fix fiat600 Trunk Lid Welding",
    "Fix fiatFiorino Hood",
    "Fix fiatFiorino Hood Welding",
    "Fix fiatFiorino Trunk Lid",
    "Fix fiatFiorino Trunk Lid Welding",
    "Fix fiatSpazio147 Hood",
    "Fix fiatSpazio147 Hood Welding",
    "Fix fiatSpazio147 Trunk Lid",
    "Fix fiatSpazio147 Trunk Lid Welding",
    "Fix rastrojero Flete Trunk Lid",
    "Fix rastrojero Flete Trunk Lid Welding",
    "Fix rastrojero Flete Trunk Welding",
    "Fix rastrojero Hood",
    "Fix rastrojero Hood Welding",
    "Fix rastrojero Trunk Lid",
    "Fix rastrojero Trunk Lid Welding",
    "Fix renault12 Hood",
    "Fix renault12 Hood Welding",
    "Fix renault12 Trunk Lid",
    "Fix renault12 Trunk Lid Welding",
    "Fix renault12Break Hood",
    "Fix renault12Break Hood Welding",
    "Fix renault12Break Trunk Lid",
    "Fix renault12Break Trunk Lid Welding",
    "Fix renaultFuego Hood",
    "Fix renaultFuego Hood Welding",
    "Fix renaultFuego Trunk Lid",
    "Fix renaultFuego Trunk Lid Welding",
    "Fix renaultTrafic Hood",
    "Fix renaultTrafic Hood Welding",
    "Fix renaultTrafic Trunk Lid",
    "Fix renaultTrafic Trunk Lid Welding",
    "LC76Awning Repair",
    "LC76BullBar Repair",
    "LC76DrivingLights Repair",
    "LC76FuelTank Repair",
    "LC76HiLiftJack Repair",
    "LC76JerryHolders Repair",
    "LC76LampGuard Repair",
    "LC76LimbRisers Repair",
    "LC76RecoveryBoards Repair",
    "LC76RecoveryHitch Repair",
    "LC76RecoveryShackles Repair",
    "LC76RoofPlatform Repair",
    "LC76RoofTent Repair",
    "LC76SheriffCarrier Repair",
    "LC76SideJerryRack Repair",
    "LC76UHFAntenna Repair",
    "LC76Weathershields Repair",
    "LC76WindowArmour Repair",
    "LC76WindscreenVisor Repair",
    "LC76WorkLights Repair",
    "JB_RepairHardStorage",
    "JB_RepairMetalStorage",
    "JB_RepairMilkCrate",
    "JB_RepairSackStorage",
    "JB_RepairSoftStorage",
    "JB_RepairSaddle",
    "JB_RepairExhaust",
    "JB_RepairTank",
    "JB_RepairSuspension",
    "JB_RepairBrakes",
    "JB_RepairBattery",
    "JB_RepairGuards",
    "JB_RepairWoodCrate",
    "Fix ATA Trunk Welding",
    "Fix ATABullbar",
    "Fix 76 Chevrolet K Series Extra Welding",
    "Fix 86 Oshkosh P19A Bumper Welding",
    "Fix 89 Batmobile Armor Welding",
    "Fix BigTank Welding",
    "91chevyLuminaFrontSideMesh3",
}

-- Optional: also ALWAYS hide by required item fullType(s)
local HIDE_BY_REQUIRE_FULLTYPE = {
    -- e.g., "Base.EngineDoor1",
}

-- Optional: ALWAYS hide with custom predicates
local HIDE_PREDICATES = {
    -- function(fixing, brokenObject) return false end,
}

-- Vanilla "Fixing" recipes that correspond to OUR Lua recipes.
-- These are hidden ONLY when we prefer Lua (i.e., vanilla should be hidden).
local OURS_BY_NAME = {
    "VRO Fix Gas Tank Welding",
    "VRO Fix Gas Tank",
    "VRO Fix Gas Tank Small Welding",
    "VRO Fix Gas Tank Small",
    "VRO Fix Trailer Welding",
    "VRO Fix Trailer",
    "VRO Fix Trailer 1",
    "VRO Fix Trailer Lids Welding",
    "VRO Fix Trailer Lids",
    "VRO Fix Trailer Lids 1",
    "VRO Fix Hood Welding",
    "VRO Fix Hood",
    "VRO Fix Military Hood Welding",
    "VRO Fix Military Hood",
    "VRO Fix KI5 Wood Parts",
    "VRO Fix Small Trunk Welding",
    "VRO Fix Small Trunk",
    "VRO Fix Small Trunk 1",
    "VRO Fix Trunk Welding",
    "VRO Fix Trunk",
    "VRO Fix Trunk 1",
    "VRO Fix Trunk Welding Military",
    "VRO Fix Trunk Military",
    "VRO Fix Trunk Door Welding",
    "VRO Fix Trunk Door",
    "VRO Fix Trunk Door Welding Military",
    "VRO Fix Trunk Door Military",
    "VRO Fix Door Welding",
    "VRO Fix Door",
    "VRO Fix Door 1",
    "VRO Fix Door Welding Military",
    "VRO Fix Door Military",
    "VRO Fix Glove box",
    "VRO Fix Glove box 1",
    "VRO Fix Glove Box Welding",
    "VRO Fix Car seat",
    "VRO Fix Car seat 1",
    "VRO Fix Car seat 2",
    "VRO Fix Car seat 3",
    "VRO Fix Tire",
    "VRO Fix Military Tire",
    "VRO Fix Small Brake",
    "VRO Fix Small Brake Welding",
    "VRO Fix Brake",
    "VRO Fix Brake Welding",
    "VRO Fix Military Brake Welding",
    "VRO Fix Battery",
    "VRO Fix Large Battery",
    "VRO Fix Small Suspension Welding",
    "VRO Fix Small Suspension 1",
    "VRO Fix Suspension Welding",
    "VRO Fix Suspension 1",
    "VRO Fix Military Suspension Welding",
    "VRO Fix Military Suspension 1",
    "VRO Fix Small Muffler Welding",
    "VRO Fix Small Muffler",
    "VRO Fix Small Muffler 1",
    "VRO Fix Muffler Welding",
    "VRO Fix Muffler",
    "VRO Fix Muffler 1",
    "VRO Fix Window Welding",
    "VRO Fix Window",
    "VRO Fix Window 1",
    "VRO Fix Military Windows Welding",
    "VRO Fix Radio",
    "VRO Fix Light",
    "VRO Fix Misc Electronics",
    "VRO Fix Roof Rack Welding",
    "VRO Fix Roof Rack",
    "VRO Fix Roof Rack 1",
    "VRO Fix Bullbar Welding",
    "VRO Fix Bullbar",
    "VRO Fix Bullbar 1",
    "VRO Fix Saddlebags Hard",
    "VRO Fix Saddlebags Hard 1",
    "VRO Fix SoftTops",
    "VRO Fix SoftTops 1",
    "VRO Fix SoftTops 2",
    "VRO Fix Panels Welding",
    "VRO Fix Panels",
    "VRO Fix Panels 1",
    "VRO Fix Hubcaps Welding",
    "VRO Fix Tank Containers",
    "VRO Fix Vehicle Shovel",
    "VRO Fix Tire FixAFlat",
}

-- Optional: hide these ONLY when using Lua recipes, by required item fullType
local OURS_BY_REQUIRE_FULLTYPE = {
    -- e.g., "Base.NormalGasTank1",
}

-- Optional: predicates that hide ONLY when using Lua recipes
local OURS_PREDICATES = {
    -- function(fixing, brokenObject) return false end,
}

-- Internals
local _alwaysNameSet = {}
if HIDE_BY_NAME[1] ~= nil then
  for i = 1, #HIDE_BY_NAME do
    local n = HIDE_BY_NAME[i]
    if type(n) == "string" then _alwaysNameSet[n] = true end
  end
end

local _alwaysReqSet = {}
if HIDE_BY_REQUIRE_FULLTYPE[1] ~= nil then
  for i = 1, #HIDE_BY_REQUIRE_FULLTYPE do
    local ft = HIDE_BY_REQUIRE_FULLTYPE[i]
    if type(ft) == "string" then _alwaysReqSet[ft] = true end
  end
end

local _oursNameSet = {}
if OURS_BY_NAME[1] ~= nil then
  for i = 1, #OURS_BY_NAME do
    local n = OURS_BY_NAME[i]
    if type(n) == "string" then _oursNameSet[n] = true end
  end
end

local _oursReqSet = {}
if OURS_BY_REQUIRE_FULLTYPE[1] ~= nil then
  for i = 1, #OURS_BY_REQUIRE_FULLTYPE do
    local ft = OURS_BY_REQUIRE_FULLTYPE[i]
    if type(ft) == "string" then _oursReqSet[ft] = true end
  end
end

local function _inReqSet(fixing, reqSet)
    if not (fixing and fixing.getRequiredItem) then return false end
    local req = fixing:getRequiredItem()
    if not (req and req.size) then return false end
    for i = 0, req:size()-1 do
        local ft = req:get(i)
        if reqSet[ft] then return true end
    end
    return false
end

local function _anyTrue(preds, fixing, brokenObject)
  if not (preds and preds[1] ~= nil) then return false end
  for i = 1, #preds do
    local pred = preds[i]
    if type(pred) == "function" then
      local ok, res = pcall(pred, fixing, brokenObject)
      if ok and res then return true end
    end
  end
  return false
end

-- Prefer Lua when the sandbox toggle is OFF.
-- Read via helper if available; otherwise support both var shapes.
local function _preferLuaRecipes()
    if VRO and VRO.UseVanillaFixingRecipes then
        return not VRO.UseVanillaFixingRecipes()
    end
    if SandboxVars then
        if SandboxVars.VRO_UseVanillaFixingRecipes ~= nil then
            return not SandboxVars.VRO_UseVanillaFixingRecipes
        end
        if SandboxVars.VRO and SandboxVars.VRO.UseVanillaFixingRecipes ~= nil then
            return not SandboxVars.VRO.UseVanillaFixingRecipes
        end
    end
    return true
end

local function _shouldHideFixing(fixing, brokenObject)
    local name = fixing and fixing.getName and fixing:getName() or nil

    -- ALWAYS hidden group
    if name and _alwaysNameSet[name] then return true end
    if _inReqSet(fixing, _alwaysReqSet) then return true end
    if _anyTrue(HIDE_PREDICATES, fixing, brokenObject) then return true end

    -- OURS group (only when preferring Lua)
    if _preferLuaRecipes() then
        if name and _oursNameSet[name] then return true end
        if _inReqSet(fixing, _oursReqSet) then return true end
        if _anyTrue(OURS_PREDICATES, fixing, brokenObject) then return true end
    end

    return false
end

-- Wrap vanilla so hidden recipes never get added (module-scoped, hot-reload safe)
do
  VRO.hooks = VRO.hooks or {}

  -- Use the original if we saved it before; otherwise capture current vanilla
  local orig = VRO.hooks.orig_buildFixingMenu or ISInventoryPaneContextMenu.buildFixingMenu
  if orig then
    local function wrapped(brokenObject, player, fixing, fixingNum, fixOption, subMenuFix, vehiclePart)
      if _shouldHideFixing(fixing, brokenObject) then return end
      return orig(brokenObject, player, fixing, fixingNum, fixOption, subMenuFix, vehiclePart)
    end

    -- Reinstall wrapper every load to pick up any code changes
    ISInventoryPaneContextMenu.buildFixingMenu = wrapped
    VRO.hooks.orig_buildFixingMenu    = orig
    VRO.hooks.wrapped_buildFixingMenu = wrapped
  end
end


-- Tiny runtime API
VRO.HideVanillaFixings = VRO.HideVanillaFixings or {}

function VRO.HideVanillaFixings.hideByName(name)               _alwaysNameSet[name] = true end
function VRO.HideVanillaFixings.hideByRequire(fullType)        _alwaysReqSet[fullType] = true end
function VRO.HideVanillaFixings.hideIf(fn)                     HIDE_PREDICATES[#HIDE_PREDICATES+1] = fn end
function VRO.HideVanillaFixings.hideOursByName(name)           _oursNameSet[name] = true end
function VRO.HideVanillaFixings.hideOursByRequire(fullType)    _oursReqSet[fullType] = true end
function VRO.HideVanillaFixings.hideOursIf(fn)                 OURS_PREDICATES[#OURS_PREDICATES+1] = fn end
function VRO.HideVanillaFixings.shouldHide(fixing, brokenObject) return _shouldHideFixing(fixing, brokenObject) end
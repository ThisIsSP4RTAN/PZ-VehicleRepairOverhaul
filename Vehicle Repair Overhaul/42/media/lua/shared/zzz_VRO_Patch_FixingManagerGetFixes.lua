if FixingManager and FixingManager.getFixes and not FixingManager._VRO_orig_getFixes then
    FixingManager._VRO_orig_getFixes = FixingManager.getFixes

    -- Null-safe reimplementation of vanilla getFixes (behaviour unchanged).
    local function _VRO_safeGetFixes_Fallback(InventoryItem)
        if not InventoryItem or not InventoryItem.getFullType then
            return nil
        end

        local ft = InventoryItem:getFullType()
        if not ft then
            return nil
        end

        if not (ScriptManager and ScriptManager.instance and ScriptManager.instance.getAllFixing) then
            return nil
        end

        if not ArrayList then
            return nil
        end

        local sm = ScriptManager.instance

        local all = ArrayList.new()
        local okAll = pcall(function()
            sm:getAllFixing(all)
        end)
        if not okAll then
            return nil
        end

        local out = ArrayList.new()

        for i = 0, all:size() - 1 do
            local fixing = all:get(i)
            if fixing and fixing.getRequiredItem then
                local req = fixing:getRequiredItem()
                if req and req.contains and req:contains(ft) then
                    out:add(fixing)
                end
            end
        end

        return out
    end

    -- Best-effort name for a Fixing, for logging the offender.
    local function _VRO_fixingName(fixing)
        local ok, name
        if fixing.getName then
            ok, name = pcall(function() return fixing:getName() end)
            if ok and name then return tostring(name) end
        end
        if fixing.getFullName then
            ok, name = pcall(function() return fixing:getFullName() end)
            if ok and name then return tostring(name) end
        end
        return tostring(fixing)
    end

    -- One-time registry scan. Returns:
    --   true  = every Fixing has a required-item list; vanilla getFixes is safe to call.
    --   false = at least one Fixing has a null required-item list; vanilla would NPE, so
    --           all lookups must use the safe fallback.
    --   nil   = couldn't scan yet (ScriptManager not ready); try again next call.
    -- The result is cached once a real scan succeeds, because the fixing registry is
    -- static after mods finish loading.
    local _VRO_registryClean = nil
    local function _VRO_checkRegistry()
        if _VRO_registryClean ~= nil then
            return _VRO_registryClean
        end
        if not (ScriptManager and ScriptManager.instance and ScriptManager.instance.getAllFixing and ArrayList) then
            return nil
        end

        local all = ArrayList.new()
        local okAll = pcall(function()
            ScriptManager.instance:getAllFixing(all)
        end)
        if not okAll then
            return nil
        end

        local bad = 0
        for i = 0, all:size() - 1 do
            local fixing = all:get(i)
            if fixing and fixing.getRequiredItem then
                local req = fixing:getRequiredItem()
                if not req then
                    bad = bad + 1
                    print("[VRO] WARNING: Fixing '" .. _VRO_fixingName(fixing)
                        .. "' has a null required-item list (likely from another mod). This breaks "
                        .. "vanilla FixingManager.getFixes; VRO is using its safe fallback. "
                        .. "Report this Fixing to that mod's author.")
                end
            end
        end

        _VRO_registryClean = (bad == 0)
        if not _VRO_registryClean then
            print("[VRO] " .. tostring(bad) .. " malformed Fixing definition(s) detected; "
                .. "FixingManager.getFixes routed through the safe fallback for this session.")
        end
        return _VRO_registryClean
    end

    FixingManager.getFixes = function(InventoryItem)
        if not InventoryItem then
            return nil
        end

        -- If a malformed Fixing exists, skip the throwing Java method entirely.
        local clean = _VRO_checkRegistry()
        if clean == false then
            return _VRO_safeGetFixes_Fallback(InventoryItem)
        end

        -- Registry clean (or not yet verifiable): call vanilla, fall back on any failure.
        local ok, res = pcall(FixingManager._VRO_orig_getFixes, InventoryItem)
        if ok and res then
            return res
        end

        return _VRO_safeGetFixes_Fallback(InventoryItem)
    end
end
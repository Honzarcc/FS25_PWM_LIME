--
-- Liquid Lime Sprayer Specialization
-- Reduces lime CONSUMPTION while maintaining FULL pH correction
--
-- KEY CONCEPT: Base game handles pH map correction at 100%.
--              We only reduce what's taken from the tank!
--
-- @author Honza.rcc
-- @version 3.0.0
-- @date 2025-11-21
-- @license MIT
--

LiquidLimeSprayer = {}

LiquidLimeSprayer.MOD_NAME = g_currentModName
LiquidLimeSprayer.SPEC_NAME = "spec_" .. g_currentModName .. ".liquidLimeSprayer"

-- Hardcoded usage reduction: Tank uses 30%, Ground gets 100%
LiquidLimeSprayer.USAGE_PERCENT = 30  -- Fixed at 30% tank usage

function LiquidLimeSprayer.prerequisitesPresent(specializations)
    return SpecializationUtil.hasSpecialization(Sprayer, specializations)
end

function LiquidLimeSprayer.initSpecialization()
    local schema = Vehicle.xmlSchema
    schema:setXMLSpecializationType("LiquidLimeSprayer")
    
    -- Configuration for liquid lime application
    schema:register(XMLValueType.BOOL, "vehicle.liquidLimeSprayer#enabled", "Enable liquid lime support", true)
    schema:register(XMLValueType.FLOAT, "vehicle.liquidLimeSprayer#targetPH", "Target pH value", 7.0)
    
    schema:setXMLSpecializationType()
end

function LiquidLimeSprayer.registerFunctions(vehicleType)
    -- No custom functions needed - usage is hardcoded
end

function LiquidLimeSprayer.registerOverwrittenFunctions(vehicleType)
    SpecializationUtil.registerOverwrittenFunction(vehicleType, "getSprayerUsage", LiquidLimeSprayer.getSprayerUsage)
end

function LiquidLimeSprayer.registerEventListeners(vehicleType)
    SpecializationUtil.registerEventListener(vehicleType, "onLoad", LiquidLimeSprayer)
    SpecializationUtil.registerEventListener(vehicleType, "onPostLoad", LiquidLimeSprayer)
end

function LiquidLimeSprayer:onLoad(savegame)
    local spec = self[LiquidLimeSprayer.SPEC_NAME]
    
    -- Basic configuration
    spec.enabled = self.xmlFile:getValue("vehicle.liquidLimeSprayer#enabled", true)
    spec.targetPH = self.xmlFile:getValue("vehicle.liquidLimeSprayer#targetPH", 7.0)
    
    -- Check for PWM equipment (Precision Farming configuration)
    spec.hasPWMEquipment = (self.configurations["pulseWidthModulation"] or 1) > 1
    
    -- Check for Precision Farming integration
    spec.hasPrecisionFarming = g_modIsLoaded["FS25_precisionFarming"] or g_modIsLoaded["FS25_precisionFarming_mod"]
    if spec.hasPrecisionFarming and g_precisionFarming ~= nil then
        spec.pHMap = g_precisionFarming.pHMap
    end
    
    -- Check for Liquid Lime mod integration
    spec.liquidLimeFillType = nil
    if g_fillTypeManager:getFillTypeByName("LIQUIDLIME") ~= nil then
        spec.liquidLimeFillType = g_fillTypeManager:getFillTypeIndexByName("LIQUIDLIME")
    else
        spec.liquidLimeFillType = FillType.LIME
    end
    
    -- Statistics
    spec.statistics = {
        totalLimeApplied = 0,
        totalAreaCovered = 0,
        usageSavingPercent = 0
    }
    
    -- Debug mode
    spec.debug = true
    
    print(string.format("[LiquidLimeSprayer] Loaded for %s - PWM: %s, Usage: %d%% (hardcoded)", 
        self:getFullName(), 
        tostring(spec.hasPWMEquipment),
        LiquidLimeSprayer.USAGE_PERCENT))
end

function LiquidLimeSprayer:onPostLoad(savegame)
    -- Nothing to load from savegame - settings are global
end



-- Override getSprayerUsage to reduce CONSUMPTION ONLY (not pH correction!)
-- CRITICAL: The base game (superFunc) handles pH map writing.
--           We only reduce what's deducted from the tank!
function LiquidLimeSprayer:getSprayerUsage(superFunc, fillType, dt)
    local spec = self[LiquidLimeSprayer.SPEC_NAME]
    
    -- Check if we're using liquid lime
    if not ((fillType == spec.liquidLimeFillType or fillType == FillType.LIME) and spec.enabled and self:getIsTurnedOn()) then
        return superFunc(self, fillType, dt)
    end
    
    -- Call the base function to get FULL usage (what should be applied to ground)
    -- This ensures pH map correction happens at 100% strength
    local fullUsage = superFunc(self, fillType, dt)
    
    -- Use hardcoded 30% tank usage
    local usageMultiplier = LiquidLimeSprayer.USAGE_PERCENT / 100.0
    
    -- Reduce only the consumption from tank
    local reducedUsage = fullUsage * usageMultiplier
    
    -- Update statistics
    spec.statistics.totalLimeApplied = spec.statistics.totalLimeApplied + reducedUsage
    spec.statistics.usageSavingPercent = 100 - LiquidLimeSprayer.USAGE_PERCENT
    
    if spec.debug and reducedUsage > 0 then
        print(string.format("[LiquidLime] Tank: %.3fL (%d%%) | Ground: %.3fL (100%% pH correction)", 
            reducedUsage, LiquidLimeSprayer.USAGE_PERCENT, fullUsage))
    end
    
    -- Return REDUCED usage (taken from tank)
    -- But pH map already got FULL correction from superFunc call!
    return reducedUsage
end

-- Debug display
function LiquidLimeSprayer:draw()
    local spec = self[LiquidLimeSprayer.SPEC_NAME]
    
    if not spec.enabled or not spec.debug then
        return
    end
    
    local y = 0.95
    local x = 0.02
    local size = 0.012
    
    setTextAlignment(RenderText.ALIGN_LEFT)
    setTextBold(false)
    setTextColor(1, 1, 1, 1)
    
    renderText(x, y, size, "=== Liquid Lime Sprayer ===")
    y = y - 0.02
    
    renderText(x, y, size, string.format("Tank Usage: %d%% | pH Map: 100%%", LiquidLimeSprayer.USAGE_PERCENT))
    y = y - 0.015
    
    renderText(x, y, size, string.format("Savings: %d%%", 100 - LiquidLimeSprayer.USAGE_PERCENT))
    y = y - 0.015
    
    renderText(x, y, size, string.format("PWM Equipment: %s", spec.hasPWMEquipment and "YES" or "NO"))
    y = y - 0.015
    
    renderText(x, y, size, string.format("Total Consumed: %.1f L", spec.statistics.totalLimeApplied))
    
    setTextAlignment(RenderText.ALIGN_LEFT)
end

-- Register specialization
print("[LiquidLimeSprayer] Specialization loaded (Global Settings Version)")

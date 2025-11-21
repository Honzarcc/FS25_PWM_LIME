---
--- Liquid Lime Initialization Script
--- Ensures LIME filltype is available in sprayers and registers spray type
---

LiquidLimeInit = {}

local modDirectory = g_currentModDirectory or ""
local modName = g_currentModName or "FS25_LiquidLime"

function LiquidLimeInit:loadMap()
    print(string.format("[%s] Initializing Liquid Lime support for sprayers", modName))
    
    -- Check for LIME filltype
    local limeFillType = g_fillTypeManager:getFillTypeByName("LIME")
    if limeFillType ~= nil then
        print(string.format("[%s] LIME filltype found (index: %d)", modName, limeFillType.index))
    else
        print(string.format("[%s] WARNING: LIME filltype not found!", modName))
    end
    
    -- Check for LIQUIDLIME filltype from FS25_Liquid_Lime mod
    local liquidLimeFillType = g_fillTypeManager:getFillTypeByName("LIQUIDLIME")
    if liquidLimeFillType ~= nil then
        print(string.format("[%s] LIQUIDLIME filltype detected (index: %d) - using FS25_Liquid_Lime mod", 
            modName, liquidLimeFillType.index))
    else
        print(string.format("[%s] LIQUIDLIME filltype not found - will use standard LIME", modName))
    end
    
    -- Register LIME spray type if not already registered
    local limeSprayType = g_sprayTypeManager:getSprayTypeByName("LIME")
    if limeSprayType == nil then
        print(string.format("[%s] Registering LIME spray type", modName))
        
        -- Get LIME field spray value
        local limeGroundType = g_currentMission.fieldGroundSystem:getFieldSprayValueByName("LIME")
        if limeGroundType ~= nil then
            -- Register spray type: name, litersPerSecond, type, sprayGroundType, isBaseType
            g_sprayTypeManager:addSprayType("LIME", 0.0815, "LIME", limeGroundType, true)
            print(string.format("[%s] LIME spray type registered successfully", modName))
        else
            print(string.format("[%s] WARNING: LIME ground type not found!", modName))
        end
    else
        print(string.format("[%s] LIME spray type already registered", modName))
    end
    
    print(string.format("[%s] Initialization complete", modName))
end

function LiquidLimeInit:deleteMap()
end

function LiquidLimeInit:mouseEvent(posX, posY, isDown, isUp, button)
end

function LiquidLimeInit:keyEvent(unicode, sym, modifier, isDown)
end

function LiquidLimeInit:update(dt)
end

function LiquidLimeInit:draw()
end

addModEventListener(LiquidLimeInit)

print("LiquidLimeInit script loaded")

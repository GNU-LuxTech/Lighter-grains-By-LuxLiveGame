-- Lighter grains By LuxLiveGame (Project Zomboid Build 42)
-- Lowers fresh grain sheaf encumbrance from 1.0 to 0.5 and dried grain sheaves from 1.0 to 0.05.

local GRAIN_WEIGHTS = {
    ["Base.BarleySheaf"]      = 0.5,
    ["Base.RyeSheaf"]         = 0.5,
    ["Base.WheatSheaf"]       = 0.5,
    ["Base.BarleySheafDried"] = 0.05,
    ["Base.RyeSheafDried"]    = 0.05,
    ["Base.WheatSheafDried"]  = 0.05,
}

local function applyLighterGrainWeights()
    local sm = getScriptManager()
    if not sm then return end

    local updated = 0
    for fullType, newWeight in pairs(GRAIN_WEIGHTS) do
        local item = sm:getItem(fullType)
        if item then
            if item.setActualWeight then
                item:setActualWeight(newWeight)
            end
            if item.DoParam then
                item:DoParam("Weight = " .. tostring(newWeight))
            end
            updated = updated + 1
        end
    end

    print(string.format("[LighterGrainsByLuxLiveGame] Applied lighter weights to %d grain items.", updated))
end

Events.OnGameBoot.Add(applyLighterGrainWeights)
Events.OnInitGlobalModData.Add(applyLighterGrainWeights)

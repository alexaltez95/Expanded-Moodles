-- ADDITIONAL EFFECTS TO WETNESS MOODLE
function EMgetAColdWhenWet(player, bodyDamage)
    --print("EM Logger: running EMgetAColdWhenWet function")
    if player:getMoodles():getMoodleLevel(MoodleType.Wet) == 1 then
        player:getModData().EMgenerateAColdChance = player:getModData().EMgenerateAColdChance + 1
    elseif player:getMoodles():getMoodleLevel(MoodleType.Wet) == 2 then
        player:getModData().EMgenerateAColdChance = player:getModData().EMgenerateAColdChance + 2
    elseif player:getMoodles():getMoodleLevel(MoodleType.Wet) == 3 then
        player:getModData().EMgenerateAColdChance = player:getModData().EMgenerateAColdChance + 3
        EMgenerateACold(player, bodyDamage, 500, ZombRand(25, 50))
    elseif player:getMoodles():getMoodleLevel(MoodleType.Wet) == 4 then
        player:getModData().EMgenerateAColdChance = player:getModData().EMgenerateAColdChance + 4
        EMgenerateACold(player, bodyDamage, 300, ZombRand(25, 50))
    else
        player:getModData().EMgenerateAColdChance = player:getModData().EMgenerateAColdChance - 1
        if player:getModData().EMgenerateAColdChance < 0 then
            player:getModData().EMgenerateAColdChance = 0
        end
    end
    --print("EM Logger: EMgenerateAColdChance: " .. player:getModData().EMgenerateAColdChance)
end

function EMgenerateACold(player, bodyDamage, baseRange, coldStrength)
    --print("EM Logger: running EMgenerateACold function")
    
    local currentColdStrength = bodyDamage:getColdStrength()
    local auxRange = baseRange
    --print("EM Logger: auxRange: " .. auxRange)
    -- Increases the range if Outdoorsman is present
    if player:HasTrait("Outdoorsman") then
        --print("EM Logger: Player has Outdoorsman trait, increasing range")
        auxRange = auxRange * 1.3
    end
    -- Increases the range if Resilient is present
    if player:HasTrait("Resilient") then
        --print("EM Logger: Player has Resilient trait, increasing range")
        auxRange = auxRange * 1.5
    -- Decreases the range if ProneToIllness is present
    elseif player:HasTrait("ProneToIllness") then
        --print("EM Logger: Player has ProneToIllness trait, decreasing range")
        auxRange = auxRange * 0.5
    end
    --print("EM Logger: auxRange: " .. auxRange)
    local range = auxRange - player:getModData().EMgenerateAColdChance
    if range < 0 then
        range = 0
    end
    --print("EM Logger: range: " .. range)
    if ZombRand(range) == 0 then
        --print("EM Logger: Player generated a cold")
        bodyDamage:setHasACold(true)
        bodyDamage:setColdStrength(currentColdStrength + coldStrength)
        player:getModData().EMgenerateAColdChance = 0
    end
end
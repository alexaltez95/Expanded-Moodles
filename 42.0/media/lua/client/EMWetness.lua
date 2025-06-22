-- ADDITIONAL EFFECTS TO WETNESS MOODLE
function EMgetAColdWhenWet(player, bodyDamage)
    --print("EM Logger: running EMgetAColdWhenWet function");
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
end

function EMgenerateACold(player, bodyDamage, baseRange, coldStrength)
    --print("EM Logger: running EMgenerateACold function")
    
    local currentColdStrength = bodyDamage:getColdStrength()
    local auxRange = baseRange
    -- Increases the range if Outdoorsman is present
    if player:HasTrait("Outdoorsman") then
        auxRange = auxRange * 1.3
    end
    -- Increases the range if Resilient is present
    if player:HasTrait("Resilient") then
        auxRange = auxRange * 1.5
    -- Decreases the range if ProneToIllness is present
    elseif player:HasTrait("ProneToIllness") then
        auxRange = auxRange * 0.5
    end
    local range = auxRange - player:getModData().EMgenerateAColdChance
    if range < 0 then
        range = 0
    end
    if ZombRand(range) == 0 then
        bodyDamage:setHasACold(true)
        bodyDamage:setColdStrength(currentColdStrength + coldStrength)
        player:getModData().EMgenerateAColdChance = 0
    end
end
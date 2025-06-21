-- GENERAL UTILS
function EMgetPlayerBodyPartFromString(bodyDamage, bodyPartString)
    local bodyPartAux = BodyPartType.FromString(bodyPartString)
    local playerBodyPart = bodyDamage:getBodyPart(bodyPartAux)
    return playerBodyPart
end

-- PLAYER STATS 
function EMincreaseFoodSickness(player, chance, poison)
    --print("EM Logger: running EMincreaseFoodSickness function")
    --print("EM Logger: Chance: " .. chance)
    --print("EM Logger: Poison: " .. poison)
    local currentFoodPoison = player:getBodyDamage():getFoodSicknessLevel()
    if chance == 0 then
        if ZombRand(2) == 0 then
            player:playEmote("dtpoisonvomit")
        else
            player:playEmote("dtsmellgag")
        end

        if player:HasTrait("SlowHealer") then
            poison = poison * 1.1
            --print("EM Logger: player has trait SlowHealer")
            --print("EM Logger: Poison: " .. poison)
        elseif player:HasTrait("FastHealer") then
            poison = poison * 0.9
            --print("EM Logger: player has trait FastHealer")
            --print("EM Logger: Poison: " .. poison)
        end
        if player:HasTrait("WeakStomach") then
            poison = poison * 1.2
            --print("EM Logger: player has trait WeakStomach")
            --print("EM Logger: Poison: " .. poison)
        elseif player:HasTrait("IronGut") then
            poison = poison * 0.8;
            --print("EM Logger: player has trait IronGut")
            --print("EM Logger: Poison: " .. poison)
        end
        if player:HasTrait("ProneToIllness") then
            poison = poison * 1.3
            --print("EM Logger: player has trait ProneToIllness")
            --print("EM Logger: Poison: " .. poison)
        elseif player:HasTrait("Resilient") then
            poison = poison * 0.7
            --print("EM Logger: player has trait Resilient")
            --print("EM Logger: Poison: " .. poison)
        end

        player:getBodyDamage():setFoodSicknessLevel(currentFoodPoison + poison)

        if player:getBodyDamage():getFoodSicknessLevel() > 100 then
            player:getBodyDamage():setFoodSicknessLevel(100)
        end
    end
end

function EMincreaseFatigue(player, chance, fatigue)
    --print("EM Logger: running EMincreaseFatigue function");
    if chance == 0 then
        if not player:isAsleep() then
            --print("EM Logger: player is not sleeping, increasing fatigue")
            local currentFatigue = player:getStats():getFatigue()
            player:getStats():setFatigue(currentFatigue + fatigue)
            if player:getStats():getFatigue() > 1 then
                player:getStats():setFatigue(1)
            end
        end
    end
end

function EMdecreaseEndurance(player, chance, endurance)
    --print("EM Logger: running EMdecreaseEndurance function")
    if chance == 0 then
        if not player:isAsleep() then
            --print("EM Logger: player is not sleeping, decreasing endurance")
            local currentEndurance = player:getStats():getEndurance()
            player:getStats():setEndurance(currentEndurance - endurance)
            if player:getStats():getEndurance() < 0 then
                player:getStats():setEndurance(0)
            end
        end
    end
end

function EMapplyPain(player, chance, bodyPart, pain)
    --print("EM Logger: running EMapplyPain function")
    if chance == 0 then

        local bodyDamage = player:getBodyDamage()
        local playerBodyPart = EMgetPlayerBodyPartFromString(bodyDamage, bodyPart)

        --[[ local bodyPartAux = BodyPartType.FromString(bodyPart)
        local playerBodyPart = player:getBodyDamage():getBodyPart(bodyPartAux) ]]

        local currentPain = playerBodyPart:getPain()

        playerBodyPart:setAdditionalPain(currentPain + pain)
        if playerBodyPart:getPain() > 100 then
            playerBodyPart:setAdditionalPain(100)
        end
    end
end

function EMgenerateACold(player, baseRange, coldStrength)
    --print("EM Logger: running EMgenerateACold function")
    local currentColdStrength = player:getBodyDamage():getColdStrength()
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
        player:getBodyDamage():setHasACold(true)
        player:getBodyDamage():setColdStrength(currentColdStrength + coldStrength)
        player:getModData().EMgenerateAColdChance = 0
    end
end
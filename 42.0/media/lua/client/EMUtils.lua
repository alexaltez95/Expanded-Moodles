-- GET PLAYER BODY FROM STRING
function EMgetPlayerBodyPartFromString(bodyDamage, bodyPartString)
    local bodyPartAux = BodyPartType.FromString(bodyPartString)
    local playerBodyPart = bodyDamage:getBodyPart(bodyPartAux)
    return playerBodyPart
end

-- APPLY PAIN TO PLAYER BODY PART
function EMapplyPain(bodyDamage, bodyPartString, chance, pain)
    if chance == 0 then

        local playerBodyPart = EMgetPlayerBodyPartFromString(bodyDamage, bodyPartString)

        local currentPain = playerBodyPart:getPain()

        playerBodyPart:setAdditionalPain(currentPain + pain)
        if playerBodyPart:getPain() > 100 then
            playerBodyPart:setAdditionalPain(100)
        end
    end
end

function EMincreaseStress(player, stats, chance, stress)
    if chance == 0 then
        -- Stress only increases if the player is not sleeping.
        if not player:isAsleep() then
            stats:add(CharacterStat.STRESS, stress)
        end
    end
end

function EMincreaseFatigue(player, stats, chance, fatigue)
    if chance == 0 then
        -- Fatigue only increases if the player is not sleeping.
        if not player:isAsleep() then
            stats:add(CharacterStat.FATIGUE, fatigue)
        end
    end
end

function EMdecreaseEndurance(player, stats, chance, endurance)
    if chance == 0 then
        -- Endurance only decreases if the player is not sleeping.
        if not player:isAsleep() then
            stats:remove(CharacterStat.ENDURANCE, endurance)
        end
    end
end

function EMincreaseSickness(player, stats, chance, sicknessIncrease)

    if chance == 0 then
        if ZombRand(2) == 0 then
            player:playEmote("empoisonvomit");
        else
            player:playEmote("emsmellgag");
        end

        if player:hasTrait(CharacterTrait.SLOW_HEALER) then
            sicknessIncrease = sicknessIncrease * 1.1;
        elseif player:hasTrait(CharacterTrait.FAST_HEALER) then
            sicknessIncrease = sicknessIncrease * 0.9;
        end
        if player:hasTrait(CharacterTrait.WEAK_STOMACH) then
            sicknessIncrease = sicknessIncrease * 1.2;
        elseif player:hasTrait(CharacterTrait.IRON_GUT) then
            sicknessIncrease = sicknessIncrease * 0.8;
        end
        if player:hasTrait(CharacterTrait.PRONE_TO_ILLNESS) then
            sicknessIncrease = sicknessIncrease * 1.3;
        elseif player:hasTrait(CharacterTrait.RESILIENT) then
            sicknessIncrease = sicknessIncrease * 0.7;
        end

        stats:add(CharacterStat.FOOD_SICKNESS, sicknessIncrease)
    end
end

function EMincreaseSicknessByWounds(player, stats, chance, sicknessIncrease)
    if chance == 0 then

        if ZombRand(2) == 0 then
            player:playEmote("empoisonvomit");
        else
            player:playEmote("emsmellgag");
        end

        if player:hasTrait(CharacterTrait.THIN_SKINNED) then
            sicknessIncrease = sicknessIncrease * 1.2
        elseif player:hasTrait(CharacterTrait.THICK_SKINNED) then
            sicknessIncrease = sicknessIncrease * 0.8
        end

        if player:hasTrait(CharacterTrait.PRONE_TO_ILLNESS) then
            sicknessIncrease = sicknessIncrease * 1.3
        elseif player:hasTrait(CharacterTrait.RESILIENT) then
            sicknessIncrease = sicknessIncrease * 0.7
        end

        stats:add(CharacterStat.FOOD_SICKNESS, sicknessIncrease)
    end
end
-- ADDITIONAL EFFECTS TO SICK MOODLE
function EMgetSicknessIfInjured(player, bodyDamage, stats)
    --print("EM Logger: running DTEMexpandedSicknessMoodle function");
    for i = 0, player:getBodyDamage():getBodyParts():size() - 1 do
        local bodyPart = player:getBodyDamage():getBodyParts():get(i);
        if bodyPart:getWoundInfectionLevel() > 0 then
            --print("EM Logger: bodyPart:getWoundInfectionLevel(): " .. bodyPart:getWoundInfectionLevel())
            PPUincreaseFoodSicknessByWounds(player, bodyDamage, ZombRand(3), ZombRand(bodyPart:getWoundInfectionLevel()))
            if bodyPart:getDeepWoundTime() > 0 then
                --print("EM Logger: Deep Wound Time: " .. bodyPart:getDeepWoundTime())
                PPUincreaseFoodSicknessByWounds(player, bodyDamage, ZombRand(3), ZombRand(bodyPart:getDeepWoundTime()))
            elseif bodyPart:getStitchTime() > 0 then
                --print("EM Logger: Stitch Time: " .. bodyPart:getStitchTime())
                PPUincreaseFoodSicknessByWounds(player, bodyDamage, ZombRand(3), ZombRand(bodyPart:getStitchTime() / 2))
            end
            if bodyPart:getCutTime() > 0 then
                --print("EM Logger: Cut Time: " .. bodyPart:getCutTime())
                PPUincreaseFoodSicknessByWounds(player, bodyDamage, ZombRand(3), ZombRand(bodyPart:getCutTime()))
            end
            if bodyPart:getScratchTime() > 0 then
                --print("EM Logger: Scratch Time: " .. bodyPart:getScratchTime())
                PPUincreaseFoodSicknessByWounds(player, bodyDamage, ZombRand(3), ZombRand(bodyPart:getScratchTime()))
            end
            -- For those that plays without infection
            if bodyPart:getBiteTime() > 0 then
                --print("EM Logger: Bite Time: " .. bodyPart:getBiteTime())
                PPUincreaseFoodSicknessByWounds(player, bodyDamage, ZombRand(3), ZombRand(bodyPart:getBiteTime()))
            end
        end
        if bodyPart:getDeepWoundTime() > 0 or bodyPart:getStitchTime() > 0 then
            PPUincreaseStress(player, stats, ZombRand(5), 0.15);
        end
        if bodyPart:getCutTime() > 0 then
            PPUincreaseStress(player, stats, ZombRand(5), 0.13);
        end
        if bodyPart:getScratchTime() > 0 then
            PPUincreaseStress(player, stats, ZombRand(5), 0.10);
        end
        -- For those that plays without infection
        if bodyPart:getBiteTime() > 0 then
            PPUincreaseStress(player, stats, ZombRand(5), 0.15);
        end
    end
end
-- ADDITIONAL EFFECTS TO SICK MOODLE
function EMgetSicknessIfInjured(player, stats)
    for i = 0, player:getBodyDamage():getBodyParts():size() - 1 do
        local bodyPart = player:getBodyDamage():getBodyParts():get(i);
        if bodyPart:getWoundInfectionLevel() > 0 then
            EMincreaseSicknessByWounds(player, stats, ZombRand(3), ZombRand(bodyPart:getWoundInfectionLevel()))
            if bodyPart:getDeepWoundTime() > 0 then
                EMincreaseSicknessByWounds(player, stats, ZombRand(3), ZombRand(bodyPart:getDeepWoundTime()))
            elseif bodyPart:getStitchTime() > 0 then
                EMincreaseSicknessByWounds(player, stats, ZombRand(3), ZombRand(bodyPart:getStitchTime() / 2))
            end
            if bodyPart:getCutTime() > 0 then
                EMincreaseSicknessByWounds(player, stats, ZombRand(3), ZombRand(bodyPart:getCutTime()))
            end
            if bodyPart:getScratchTime() > 0 then
                EMincreaseSicknessByWounds(player, stats, ZombRand(3), ZombRand(bodyPart:getScratchTime()))
            end
            -- For those that plays without infection
            if bodyPart:getBiteTime() > 0 then
                EMincreaseSicknessByWounds(player, stats, ZombRand(3), ZombRand(bodyPart:getBiteTime()))
            end
        end
        if bodyPart:getDeepWoundTime() > 0 and not bodyPart:getStitchTime() > 0 then
            EMincreaseStress(player, stats, ZombRand(5), 0.15);
        end
        if bodyPart:getCutTime() > 0 then
            EMincreaseStress(player, stats, ZombRand(5), 0.13);
        end
        if bodyPart:getScratchTime() > 0 then
            EMincreaseStress(player, stats, ZombRand(5), 0.10);
        end
        -- For those that plays without infection
        if bodyPart:getBiteTime() > 0 then
            EMincreaseStress(player, stats, ZombRand(5), 0.15);
        end
    end
end
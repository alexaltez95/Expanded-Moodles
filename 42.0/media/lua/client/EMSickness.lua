-- ADDITIONAL EFFECTS TO SICK MOODLE
function DTEMexpandedSicknessMoodle(player)
    --print("DT Logger: running DTEMexpandedSicknessMoodle function");
    for i = 0, player:getBodyDamage():getBodyParts():size() - 1 do
        local bodyPart = player:getBodyDamage():getBodyParts():get(i);
        if bodyPart:getWoundInfectionLevel() > 0 then
            --print("bodyPart:getWoundInfectionLevel(): " .. bodyPart:getWoundInfectionLevel())
            DTEMincreaseFoodSicknessByWounds(player, ZombRand(3), ZombRand(bodyPart:getWoundInfectionLevel()));
            if bodyPart:getDeepWoundTime() > 0 then
                --print("Deep Wound Time: " .. bodyPart:getDeepWoundTime())
                DTEMincreaseFoodSicknessByWounds(player, ZombRand(3), ZombRand(bodyPart:getDeepWoundTime()));
            elseif bodyPart:getStitchTime() > 0 then
                --print("Stitch Time: " .. bodyPart:getStitchTime())
                DTEMincreaseFoodSicknessByWounds(player, ZombRand(3), ZombRand(bodyPart:getStitchTime() / 2));
            end
            if bodyPart:getCutTime() > 0 then
                --print("Cut Time: " .. bodyPart:getCutTime())
                DTEMincreaseFoodSicknessByWounds(player, ZombRand(3), ZombRand(bodyPart:getCutTime()));
            end
            if bodyPart:getScratchTime() > 0 then
                --print("Scratch Time: " .. bodyPart:getScratchTime())
                DTEMincreaseFoodSicknessByWounds(player, ZombRand(3), ZombRand(bodyPart:getScratchTime()));
            end
            -- For those that plays without infection
            if bodyPart:getBiteTime() > 0 then
                --print("Bite Time: " .. bodyPart:getBiteTime())
                DTEMincreaseFoodSicknessByWounds(player, ZombRand(3), ZombRand(bodyPart:getBiteTime()));
            end
        end
        if bodyPart:getDeepWoundTime() > 0 or bodyPart:getStitchTime() > 0 then
            DTEMincreaseStress(player, ZombRand(5), 0.15);
        end
        if bodyPart:getCutTime() > 0 then
            DTEMincreaseStress(player, ZombRand(5), 0.13);
        end
        if bodyPart:getScratchTime() > 0 then
            DTEMincreaseStress(player, ZombRand(5), 0.10);
        end
        -- For those that plays without infection
        if bodyPart:getBiteTime() > 0 then
            DTEMincreaseStress(player, ZombRand(5), 0.15);
        end
    end
end
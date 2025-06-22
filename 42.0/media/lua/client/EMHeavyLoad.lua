-- ADDITIONAL EFFECTS TO HEAVY LOAD MOODLE
-- If the player is with a Heavy Load there are minimum chances of getting a fracture.
function EMfracturesIfHeavyLoad(player, bodyDamage)
    --print("EM Logger: running EMfracturesIfHeavyLoad function");
	
    -- The player has Heavy Load and is not in a vehicle
    if player:getMoodles():getMoodleLevel(MoodleType.HeavyLoad) == 4 and player:getVehicle() == nil then
        --print("Heavy load is Lv4, running chances");
        local baseChance = 15000
        --print("baseChance: " .. baseChance);

        -- Increase/Decrease the fracture chance based on the Strength trait present
        if player:HasTrait("Weak") then 
            baseChance = baseChance - 2000
        elseif player:HasTrait("Feeble") then 
            baseChance = baseChance - 1000
        elseif player:HasTrait("Stout") then 
            baseChance = baseChance + 1000
        elseif player:HasTrait("Strong") then 
            baseChance = baseChance + 2000
        end

        -- Decrease the fracture chance if Strong back or Metal strong back from Snake's modpack are present
        if getActivatedMods():contains("SMP_AmmoMaker") then
            if player:HasTrait("Strongback") or player:HasTrait("Strongback2") then 
                baseChance = baseChance + 1000
            elseif player:HasTrait("Metalstrongback") or player:HasTrait("Metalstrongback2") then 
                baseChance = baseChance + 2000
            end
        end

        --[[ -- Increase the fracture chance if Flimsy or Frail are present
        if player:HasTrait("Flimsy") then
            baseChance = baseChance - 1000;
        elseif player:HasTrait("Frail") then
            baseChance = baseChance - 2000;
        end
        --print("baseChance: " .. baseChance); ]]

        --[[ -- Increase the fracture chance if Anorexia is present 
        if player:HasTrait("Anorexy") then 
            baseChance = baseChance - 2000;
        end
        --print("baseChance: " .. baseChance); ]]

        
        --print("baseChance: " .. baseChance);

        --[[ -- Decrease/Increase the fracture chance if Lucky/Unlucky are present 
        if player:HasTrait("Lucky") then
            baseChance = baseChance + 1000;
        elseif player:HasTrait("Unlucky") then
            baseChance = baseChance - 1000;
        end
        --print("baseChance: " .. baseChance); ]]

        
        --print("baseChance: " .. baseChance);

        -- Increase the fracture chance if the player is moving, running or sprinting 
        if player:isPlayerMoving() and not player:isRunning() and not player:isSprinting() then
            --print("Player is walking");
            -- Player is walking 
            baseChance = baseChance - 500
        elseif player:isRunning() then 
            --print("Player is running");
            -- Player is running 
            baseChance = baseChance - 1000
        elseif player:isSprinting() then 
            --print("Player is sprinting");
            -- Player is sprinting 
            baseChance = baseChance - 2000
        end
        --print("baseChance: " .. baseChance);

        if ZombRand(baseChance) == 0 then
            --print("Fracturing the player");
            local fracturesBodyPart = {"Hand_L", "Hand_R", "ForeArm_L", "ForeArm_R", "UpperArm_L", "UpperArm_R", "Torso_Lower", "Groin", "UpperLeg_L", "UpperLeg_R", "LowerLeg_L", "LowerLeg_R", "Foot_L", "Foot_R"}
	        local bodyPartString = fracturesBodyPart[ZombRand(1, 15)]
            
            --[[ local randNumber = ZombRand(1, 15) ]]
	        --[[ local bodyPart = BodyPartType.FromString(fracturesBodyPart[randNumber])
	        local playerBodyPart = player:getBodyDamage():getBodyPart(bodyPart) ]]

            local playerBodyPart = PPUgetPlayerBodyPartFromString(bodyDamage, bodyPartString)

            playerBodyPart:setFractureTime(ZombRand(30, 50))
        end
    end
end
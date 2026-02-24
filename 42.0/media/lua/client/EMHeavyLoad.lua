-- ADDITIONAL EFFECTS TO HEAVY LOAD MOODLE
-- If the player is with a Heavy Load there are minimum chances of getting a fracture.
function EMfracturesIfHeavyLoad(player, bodyDamage)
	
    -- The player has Heavy Load and is not in a vehicle
    if player:getMoodles():getMoodleLevel(MoodleType.HEAVY_LOAD) == 4 and player:getVehicle() == nil then
        local baseChance = 15000

        -- Increase/Decrease the fracture chance based on the Strength trait present
        if player:hasTrait(CharacterTrait.WEAK) then 
            baseChance = baseChance - 2000
        elseif player:hasTrait(CharacterTrait.FEEBLE) then 
            baseChance = baseChance - 1000
        elseif player:hasTrait(CharacterTrait.STOUT) then 
            baseChance = baseChance + 1000
        elseif player:hasTrait(CharacterTrait.STRONG) then 
            baseChance = baseChance + 2000
        end

        -- Increase the fracture chance if the player is moving, running or sprinting 
        if player:isPlayerMoving() and not player:isRunning() and not player:isSprinting() then
            -- Player is walking 
            baseChance = baseChance - 500
        elseif player:isRunning() then 
            -- Player is running 
            baseChance = baseChance - 1000
        elseif player:isSprinting() then 
            -- Player is sprinting 
            baseChance = baseChance - 2000
        end
        --print("baseChance: " .. baseChance)

        if ZombRand(baseChance) == 0 then
            --print("Fracturing the player")
            local fracturesBodyPart = {"Hand_L", "Hand_R", "ForeArm_L", "ForeArm_R", "UpperArm_L", "UpperArm_R", "Torso_Lower", "Groin", "UpperLeg_L", "UpperLeg_R", "LowerLeg_L", "LowerLeg_R", "Foot_L", "Foot_R"}
	        local bodyPartString = fracturesBodyPart[ZombRand(1, #fracturesBodyPart)]

            local playerBodyPart = EMgetPlayerBodyPartFromString(bodyDamage, bodyPartString)

            playerBodyPart:setFractureTime(ZombRand(30, 50))
        end
    end
end
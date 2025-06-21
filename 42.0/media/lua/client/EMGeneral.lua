function DTEMexpandedMoodlesCheckStats(player)
    --print("DT Logger: running DTEMexpandedMoodlesCheckStats function");

    -- GETTING CURRENT STATS
    local currentDrunkeness = player:getStats():getDrunkenness();
    local currentAnger = player:getStats():getAnger();
    local currentPanic = player:getStats():getPanic();
    local currentStress = player:getStats():getStress();
    
    -- INCREASING ANGRY WHEN BEING DRUNK
    DTEMincreaseAnger(player, ZombRand(30), currentDrunkeness / 100);

    -- INCREASING STRESS & UNHAPPYNESS WHEN BEING ANGRY
    DTEMincreaseStress(player, ZombRand(20), currentAnger / 10);
    DTEMincreaseUnhappiness(player, ZombRand(30), currentAnger * 10);

    -- INCREASING WETNESS WHEN BEING PANICKED
    DTEMincreaseWetness(player, ZombRand(30), currentPanic / 10);

    -- INCREASING WETNESS WHEN BEING STRESSED
    DTEMincreaseWetness(player, ZombRand(30), currentStress * 10);

    -- PASSING OUT MECHANIC
    if player:getMoodles():getMoodleLevel(MoodleType.Tired) == 4 and player:getMoodles():getMoodleLevel(MoodleType.Panic) == 0 and
            not player:isAsleep() and player:getMoodles():getMoodleLevel(MoodleType.Hypothermia) < 3 then
        if (ZombRand(3)) == 0 then
            player:getModData().DTEMpassingOut = player:getModData().DTEMpassingOut + ZombRand(3) + (DTEMluckyUnluckyModifier(player, 3) * -1) + 1;
        end
        --print("player:getModData().DTEMpassingOut: " .. player:getModData().DTEMpassingOut);
        if player:getModData().DTEMpassingOut >= 125 then
            --print("Player reached the Pass out threshold");
            -- If the player player is not Running, Sprinting or Walking, then force to sleep
            if not player:isPlayerMoving() and not player:isRunning() and not player:isSprinting() and not player:isAiming() then
                --print("Player is not moving or aiming, increasing quiet time");
                --ISWorldObjectContextMenu.onSleepWalkToComplete(player:getPlayerNum(), nil)
                player:getModData().DTEMpassingOutQuietTime = player:getModData().DTEMpassingOutQuietTime + 1;
                --print("player:getModData().DTEMpassingOutQuietTime: " .. player:getModData().DTEMpassingOutQuietTime);
                if player:getModData().DTEMpassingOutQuietTime > 7 then
                    --print("Player is not moving or aiming, and was quiet for a while. Forcing player to sleep");
                    player:setAsleep(true);
                    UIManager.setFadeBeforeUI(player:getPlayerNum(), true)
                    UIManager.FadeOut(player:getPlayerNum(), 1)
                    player:getModData().DTEMpassingOut = 0;
                    player:getModData().DTEMpassingOutQuietTime = 0;
                end
            else
                --print("The player is not quiet, can't fall asleep");
                player:getModData().DTEMpassingOutQuietTime = 0;
                --print("player:getModData().DTEMpassingOutQuietTime: " .. player:getModData().DTEMpassingOutQuietTime);
            end
        end
    else
        --print("player:getModData().DTEMpassingOut: " .. player:getModData().DTEMpassingOut);
        player:getModData().DTEMpassingOut = player:getModData().DTEMpassingOut - 1 - player:getMoodles():getMoodleLevel(MoodleType.Panic);
        if player:getModData().DTEMpassingOut < 0 then
            player:getModData().DTEMpassingOut = 0;
        end
    end
end
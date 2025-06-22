function EMexpandedMoodlesCheckStats(player, bodyDamage, stats)
    --print("EM Logger: running EMexpandedMoodlesCheckStats function");

    -- GETTING CURRENT STATS
    local currentDrunkeness = stats:getDrunkenness()
    local currentAnger = stats:getAnger()
    local currentPanic = stats:getPanic()
    local currentStress = stats:getStress()
    
    -- INCREASING ANGRY WHEN BEING DRUNK
    PPUincreaseAnger(player, stats, ZombRand(30), currentDrunkeness / 100)

    -- INCREASING STRESS & UNHAPPYNESS WHEN BEING ANGRY
    PPUincreaseStress(player, stats, ZombRand(20), currentAnger / 10)
    PPUincreaseUnhappiness(player, bodyDamage, ZombRand(30), currentAnger * 10)

    -- INCREASING WETNESS WHEN BEING PANICKED
    PPUincreaseWetness(player, bodyDamage, ZombRand(30), currentPanic / 10)

    -- INCREASING WETNESS WHEN BEING STRESSED
    PPUincreaseWetness(player, bodyDamage, ZombRand(30), currentStress * 10)

    -- PASSING OUT MECHANIC
    if player:getMoodles():getMoodleLevel(MoodleType.Tired) == 4 and player:getMoodles():getMoodleLevel(MoodleType.Panic) == 0 and
            not player:isAsleep() and player:getMoodles():getMoodleLevel(MoodleType.Hypothermia) < 3 then
        if (ZombRand(3)) == 0 then
            player:getModData().EMpassingOut = player:getModData().EMpassingOut + ZombRand(3) + (DTEMluckyUnluckyModifier(player, 3) * -1) + 1
        end
        --print("player:getModData().EMpassingOut: " .. player:getModData().EMpassingOut)
        if player:getModData().EMpassingOut >= 125 then
            --print("EM Logger: Player reached the Pass out threshold")
            -- If the player player is not Running, Sprinting or Walking, then force to sleep
            if not player:isPlayerMoving() and not player:isRunning() and not player:isSprinting() and not player:isAiming() then
                --print("EM Logger: Player is not moving or aiming, increasing quiet time")
                --ISWorldObjectContextMenu.onSleepWalkToComplete(player:getPlayerNum(), nil)
                player:getModData().EMpassingOutQuietTime = player:getModData().EMpassingOutQuietTime + 1
                --print("player:getModData().EMpassingOutQuietTime: " .. player:getModData().EMpassingOutQuietTime)
                if player:getModData().EMpassingOutQuietTime > 7 then
                    --print("EM Logger: Player is not moving or aiming, and was quiet for a while. Forcing player to sleep")
                    player:setAsleep(true)
                    UIManager.setFadeBeforeUI(player:getPlayerNum(), true)
                    UIManager.FadeOut(player:getPlayerNum(), 1)
                    player:getModData().EMpassingOut = 0
                    player:getModData().EMpassingOutQuietTime = 0
                end
            else
                --print("EM Logger: The player is not quiet, can't fall asleep")
                player:getModData().EMpassingOutQuietTime = 0
                --print("player:getModData().EMpassingOutQuietTime: " .. player:getModData().EMpassingOutQuietTime)
            end
        end
    else
        --print("player:getModData().EMpassingOut: " .. player:getModData().EMpassingOut)
        player:getModData().EMpassingOut = player:getModData().EMpassingOut - 1 - player:getMoodles():getMoodleLevel(MoodleType.Panic)
        if player:getModData().EMpassingOut < 0 then
            player:getModData().EMpassingOut = 0
        end
    end
end
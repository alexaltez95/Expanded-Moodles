function EMexpandedMoodlesCheckStats(player, stats)
    -- GETTING CURRENT STATS
    local currentDrunkeness = stats:get(CharacterStat.INTOXICATION)
    local currentAnger = stats:get(CharacterStat.ANGER)
    local currentPanic = stats:get(CharacterStat.PANIC)
    local currentStress = stats:get(CharacterStat.STRESS)

    if ZombRand(30) == 0 then
        stats:add(CharacterStat.ANGER, currentDrunkeness / 100)
        stats:add(CharacterStat.STRESS, currentAnger / 10)
        stats:add(CharacterStat.UNHAPPINESS, currentAnger * 10)
        stats:add(CharacterStat.WETNESS, currentPanic / 10)
        stats:add(CharacterStat.WETNESS, currentStress * 10)
    end

    -- PASSING OUT MECHANIC
    if player:getMoodles():getMoodleLevel(MoodleType.TIRED) == 4 and player:getMoodles():getMoodleLevel(MoodleType.PANIC) == 0 and
        player:getMoodles():getMoodleLevel(MoodleType.HYPOTHERMIA) < 3 and not player:isAsleep() then
        if (ZombRand(3)) == 0 then
            player:getModData().EMpassingOut = player:getModData().EMpassingOut + ZombRand(3) + 1
        end
        if player:getModData().EMpassingOut >= 125 then
            -- If the player player is not Running, Sprinting or Walking, then force to sleep
            if not player:isPlayerMoving() and not player:isRunning() and not player:isSprinting() and not player:isAiming() then
                player:getModData().EMpassingOutQuietTime = player:getModData().EMpassingOutQuietTime + 1
                if player:getModData().EMpassingOutQuietTime > 7 then
                    player:setAsleep(true)
                    UIManager.setFadeBeforeUI(player:getPlayerNum(), true)
                    UIManager.FadeOut(player:getPlayerNum(), 1)
                    player:getModData().EMpassingOut = 0
                    player:getModData().EMpassingOutQuietTime = 0
                end
            else
                player:getModData().EMpassingOutQuietTime = 0
            end
        end
    else
        player:getModData().EMpassingOut = player:getModData().EMpassingOut - 1 - player:getMoodles():getMoodleLevel(MoodleType.PANIC)
        if player:getModData().EMpassingOut < 0 then
            player:getModData().EMpassingOut = 0
        end
    end
end
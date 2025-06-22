-- EveryOneMinutes Main Method to call others
function EMEveryOneMinuteMain()

    for playerIndex = 0, getNumActivePlayers()-1 do
        local player = getSpecificPlayer(playerIndex)
        -- CALL TO OTHER METHODS THAT RUNS BASED ON THE EveryOneMinute EVENT

        -- Get the player's bodyDamage
        local bodyDamage = player:getBodyDamage()
        -- Get the player's stats
        local stats = player:getStats()

        EMexpandedMoodlesCheckStats(player, bodyDamage, stats)

        EMfracturesIfHeavyLoad(player, bodyDamage)
        
    end
end
Events.EveryOneMinute.Add(EMEveryOneMinuteMain)

-- EveryTenMinutes Main Method to call others
function EMEveryTenMinutesMain()

    for playerIndex = 0, getNumActivePlayers()-1 do
        local player = getSpecificPlayer(playerIndex);
        -- CALL TO OTHER METHODS THAT RUNS BASED ON THE EveryTenMinutes EVENT

        -- Get the player's bodyDamage
        local bodyDamage = player:getBodyDamage()
        -- Get the player's stats
        local stats = player:getStats()
           
        EMgetAColdWhenWet(player, bodyDamage)

        EMextraEffectsWhenHavingACold(player, bodyDamage, stats)

        EMgetSicknessIfInjured(player, bodyDamage, stats)
    end
end
Events.EveryTenMinutes.Add(EMEveryTenMinutesMain)
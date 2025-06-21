function EMnewCharacterInitializations(playernum, character)
    print("EM Logger: running EMnewCharacterInitializations function")
    local player = getSpecificPlayer(playernum)

    -- INITIALIZATION FOR WETNESS MOODLE
    if player:getModData().EMgenerateAColdChance == nil then
        player:getModData().EMgenerateAColdChance = 0
    end

end

Events.OnCreatePlayer.Add(EMnewCharacterInitializations)
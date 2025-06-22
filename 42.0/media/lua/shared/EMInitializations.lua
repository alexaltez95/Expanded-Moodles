function EMnewCharacterInitializations(playernum, character)
    print("EM Logger: running EMnewCharacterInitializations function")
    local player = getSpecificPlayer(playernum)

    -- INITIALIZATION FOR GENERATING A COLD BY BEING WET
    if player:getModData().EMgenerateAColdChance == nil then
        player:getModData().EMgenerateAColdChance = 0
    end

    -- INITIALIZATION FOR PASSING OUT
    if player:getModData().EMpassingOut == nil then
        player:getModData().EMpassingOut = 0;
    end
    if player:getModData().EMpassingOutQuietTime == nil then
        player:getModData().EMpassingOutQuietTime = 0;
    end
end

Events.OnCreatePlayer.Add(EMnewCharacterInitializations)
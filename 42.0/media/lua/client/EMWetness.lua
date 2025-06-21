-- ADDITIONAL EFFECTS TO WETNESS MOODLE
function EMgetAColdWhenWet(player)
    --print("EM Logger: running EMgetAColdWhenWet function");
    if player:getMoodles():getMoodleLevel(MoodleType.Wet) == 1 then
        player:getModData().EMgenerateAColdChance = player:getModData().EMgenerateAColdChance + 1
    elseif player:getMoodles():getMoodleLevel(MoodleType.Wet) == 2 then
        player:getModData().EMgenerateAColdChance = player:getModData().EMgenerateAColdChance + 2
    elseif player:getMoodles():getMoodleLevel(MoodleType.Wet) == 3 then
        player:getModData().EMgenerateAColdChance = player:getModData().EMgenerateAColdChance + 3
        EMgenerateACold(player, 500, ZombRand(25, 50))
    elseif player:getMoodles():getMoodleLevel(MoodleType.Wet) == 4 then
        player:getModData().EMgenerateAColdChance = player:getModData().EMgenerateAColdChance + 4
        EMgenerateACold(player, 300, ZombRand(25, 50))
    else
        player:getModData().EMgenerateAColdChance = player:getModData().EMgenerateAColdChance - 1
        if player:getModData().EMgenerateAColdChance < 0 then
            player:getModData().EMgenerateAColdChance = 0
        end
    end
end
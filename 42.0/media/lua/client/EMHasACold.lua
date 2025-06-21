-- ADDITIONAL EFFECTS TO HASACOLD MOODLE
function EMextraEffectsWhenHavingACold(player)
    --print("EM Logger: running EMextraEffectsWhenHavingACold function");
    if player:getMoodles():getMoodleLevel(MoodleType.HasACold) == 1 then
        -- HEADACHE
        EMapplyPain(player, ZombRand(20), "Head", ZombRand(30))
    elseif player:getMoodles():getMoodleLevel(MoodleType.HasACold) == 2 then
        -- HEADACHE
        EMapplyPain(player, ZombRand(15), "Head", ZombRand(45))
        -- FATIGUE
        EMincreaseFatigue(player, ZombRand(15), 0.05)
    elseif player:getMoodles():getMoodleLevel(MoodleType.HasACold) == 3 then
        -- HEADACHE
        EMapplyPain(player, ZombRand(10), "Head", ZombRand(60))
        -- FATIGUE
        EMincreaseFatigue(player, ZombRand(13), 0.10)
        -- POISON
        EMincreaseFoodSickness(player, ZombRand(7), ZombRand(15))
    elseif player:getMoodles():getMoodleLevel(MoodleType.HasACold) == 4 then
        -- HEADACHE
        EMapplyPain(player, ZombRand(5), "Head", ZombRand(75))
        -- FATIGUE
        EMincreaseFatigue(player, ZombRand(9), 0.13)
        -- ENDURANCE
        EMdecreaseEndurance(player, ZombRand(9), 0.13)
        -- POISON
        EMincreaseFoodSickness(player, ZombRand(5), ZombRand(20))
    end
end
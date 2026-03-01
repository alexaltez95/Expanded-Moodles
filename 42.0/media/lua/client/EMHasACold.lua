-- ADDITIONAL EFFECTS TO HASACOLD MOODLE
function EMextraEffectsWhenHavingACold(player, bodyDamage, stats)
    if player:getMoodles():getMoodleLevel(MoodleType.HAS_A_COLD) == 1 then
        -- HEADACHE
        EMapplyPain(bodyDamage, "Head", ZombRand(20), ZombRand(30))
    elseif player:getMoodles():getMoodleLevel(MoodleType.HAS_A_COLD) == 2 then
        -- HEADACHE
        EMapplyPain(bodyDamage, "Head", ZombRand(15), ZombRand(45))
        -- FATIGUE
        EMincreaseFatigue(player, stats, ZombRand(15), 0.05)
    elseif player:getMoodles():getMoodleLevel(MoodleType.HAS_A_COLD) == 3 then
        -- HEADACHE
        EMapplyPain(bodyDamage, "Head", ZombRand(10), ZombRand(60))
        -- FATIGUE
        EMincreaseFatigue(player, stats, ZombRand(13), 0.10)
        -- POISON
        EMincreaseSickness(player, stats, ZombRand(7), ZombRand(15))
    elseif player:getMoodles():getMoodleLevel(MoodleType.HAS_A_COLD) == 4 then
        -- HEADACHE
        EMapplyPain(bodyDamage, "Head", ZombRand(5), ZombRand(75))
        -- FATIGUE
        EMincreaseFatigue(player, stats, ZombRand(9), 0.13)
        -- ENDURANCE
        EMdecreaseEndurance(player, stats, ZombRand(9), 0.13)
        -- POISON
        EMincreaseSickness(player, stats, ZombRand(5), ZombRand(20))
    end
end
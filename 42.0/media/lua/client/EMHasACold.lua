-- ADDITIONAL EFFECTS TO HASACOLD MOODLE
function EMextraEffectsWhenHavingACold(player, bodyDamage, stats)
    --print("EM Logger: running EMextraEffectsWhenHavingACold function")
    if player:getMoodles():getMoodleLevel(MoodleType.HasACold) == 1 then
        -- HEADACHE
        PPUapplyPain(player, bodyDamage, "Head", ZombRand(20), ZombRand(30))
    elseif player:getMoodles():getMoodleLevel(MoodleType.HasACold) == 2 then
        -- HEADACHE
        PPUapplyPain(player, bodyDamage, "Head", ZombRand(15), ZombRand(45))
        -- FATIGUE
        PPUincreaseFatigue(player, stats, ZombRand(15), 0.05)
    elseif player:getMoodles():getMoodleLevel(MoodleType.HasACold) == 3 then
        -- HEADACHE
        PPUapplyPain(player, bodyDamage, "Head", ZombRand(10), ZombRand(60))
        -- FATIGUE
        PPUincreaseFatigue(player, stats, ZombRand(13), 0.10)
        -- POISON
        PPUincreaseFoodSickness(player, bodyDamage, ZombRand(7), ZombRand(15))
    elseif player:getMoodles():getMoodleLevel(MoodleType.HasACold) == 4 then
        -- HEADACHE
        PPUapplyPain(player, bodyDamage, "Head", ZombRand(5), ZombRand(75))
        -- FATIGUE
        PPUincreaseFatigue(player, stats, ZombRand(9), 0.13)
        -- ENDURANCE
        PPUdecreaseEndurance(player, stats, ZombRand(9), 0.13)
        -- POISON
        PPUincreaseFoodSickness(player, bodyDamage, ZombRand(5), ZombRand(20))
    end
end
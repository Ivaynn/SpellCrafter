#> [tick] as player, at @s


# Get default if current value is not valid
execute unless score @s spellcrafter.actionbar matches 0..8 unless score @s spellcrafter.actionbar matches 10..18 run scoreboard players set @s spellcrafter.actionbar 11
scoreboard players operation $actionbar.mode spellcrafter.tmp = @s spellcrafter.actionbar


# 0 or 10 >> hidden
execute if score $actionbar.mode spellcrafter.tmp matches 0 run return 0
execute if score $actionbar.mode spellcrafter.tmp matches 10 run return 0

# 1-8 >> always show

# 11-18 >> show if held item is a wand
execute if score $actionbar.mode spellcrafter.tmp matches 11..18 if score $holding_wand spellcrafter.tmp matches 1 run scoreboard players remove $actionbar.mode spellcrafter.tmp 10
execute if score $actionbar.mode spellcrafter.tmp matches 11..18 run return 0


# 1 >>  ◆ 100   ⌚ 3.50         (mana value + cooldown decimals)
execute if score $actionbar.mode spellcrafter.tmp matches 1 run return run function spellcrafter:as_caster/player/actionbar/mv_cd

# 2 >>  ◆ 100   ⌚ 4            (mana value + cooldown seconds)
execute if score $actionbar.mode spellcrafter.tmp matches 2 run return run function spellcrafter:as_caster/player/actionbar/mv_cs

# 3 >>  ◆ 100/250   ⌚ 3.50     (mana max + cooldown decimals)
execute if score $actionbar.mode spellcrafter.tmp matches 3 run return run function spellcrafter:as_caster/player/actionbar/mm_cd

# 4 >>  ◆ 100/250   ⌚ 4        (mana max + cooldown seconds)
execute if score $actionbar.mode spellcrafter.tmp matches 4 run return run function spellcrafter:as_caster/player/actionbar/mm_cs

# 5 >>  100 ▌▌▌▌▌▌▌▌▌▌ 3.50      (mana bar + cooldown decimals)
execute if score $actionbar.mode spellcrafter.tmp matches 5 run return run function spellcrafter:as_caster/player/actionbar/mb_cd

# 6 >>  100 ▌▌▌▌▌▌▌▌▌▌ 4         (mana bar + cooldown seconds)
execute if score $actionbar.mode spellcrafter.tmp matches 6 run return run function spellcrafter:as_caster/player/actionbar/mb_cs

# 7 >>  ◆ 100 (30)   ⌚ 3.50    (mana wand + cooldown decimals)
execute if score $actionbar.mode spellcrafter.tmp matches 7 run return run function spellcrafter:as_caster/player/actionbar/mw_cd

# 8 >>  ◆ 100 (30)   ⌚ 4       (mana wand + cooldown seconds)
execute if score $actionbar.mode spellcrafter.tmp matches 8 run return run function spellcrafter:as_caster/player/actionbar/mw_cs

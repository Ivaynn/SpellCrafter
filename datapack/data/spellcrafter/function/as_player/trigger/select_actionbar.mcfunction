#> as player
# The input is a SpellCrafter score at 10..19

scoreboard players operation $actionbar.old spellcrafter.tmp = @s spellcrafter.actionbar


# [19] toggle "always show": 1..8 -> 11..18; 11..18 -> 1..8
execute if score @s SpellCrafter matches 19 if score $actionbar.old spellcrafter.tmp matches 0..8 run tellraw @s ["",{text:"> ",color:"#965ed6", bold:true},{text:"SpellCrafter actionbar visible while holding a wand",color:"gray"}]
execute if score @s SpellCrafter matches 19 if score $actionbar.old spellcrafter.tmp matches 0..8 run scoreboard players add @s spellcrafter.actionbar 10

execute if score @s SpellCrafter matches 19 if score $actionbar.old spellcrafter.tmp matches 10..18 run tellraw @s ["",{text:"> ",color:"#965ed6", bold:true},{text:"SpellCrafter actionbar always visible",color:"gray"}]
execute if score @s SpellCrafter matches 19 if score $actionbar.old spellcrafter.tmp matches 10..18 run scoreboard players remove @s spellcrafter.actionbar 10

execute if score @s SpellCrafter matches 19 run return 0


# [10] hide: 1..8 -> 0; 11..18 -> 10
execute if score @s SpellCrafter matches 10 run tellraw @s ["",{text:"> ",color:"#965ed6", bold:true},{text:"SpellCrafter actionbar hidden",color:"gray"}]
execute if score @s SpellCrafter matches 10 run title @s actionbar ""

execute if score @s SpellCrafter matches 10 if score $actionbar.old spellcrafter.tmp matches 0..8 run scoreboard players set @s spellcrafter.actionbar 0
execute if score @s SpellCrafter matches 10 if score $actionbar.old spellcrafter.tmp matches 10..18 run scoreboard players set @s spellcrafter.actionbar 10

execute if score @s SpellCrafter matches 10 run return 0


# [11..18] set style: 0..8 -> 1|2|3|4|5|6|7|8; 10..18 -> 11|12|13|14|15|16|17|18
execute if score @s SpellCrafter matches 11..18 run tellraw @s ["",{text:"> ",color:"#965ed6", bold:true},{text:"SpellCrafter actionbar style updated",color:"gray"}]

execute if score @s SpellCrafter matches 11..18 run scoreboard players operation @s spellcrafter.actionbar = @s SpellCrafter
execute if score @s SpellCrafter matches 11..18 if score $actionbar.old spellcrafter.tmp matches 0..8 run scoreboard players remove @s spellcrafter.actionbar 10

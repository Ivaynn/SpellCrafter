#> [tick] as server

scoreboard players operation $rem spellcrafter.tmp = $gametime spellcrafter.tmp
scoreboard players operation $rem spellcrafter.tmp %= #20 spellcrafter.math


# Runs once every second
execute if score $rem spellcrafter.tmp matches 0 as @e[type=#spellcrafter:caster,type=!minecraft:player,type=!minecraft:allay,tag=!spellcrafter.caster,tag=!spellcrafter.modified_mob,tag=!smithed.strict,tag=!smithed.entity] at @s run function spellcrafter:as_caster/nonplayer/convert/as_mob

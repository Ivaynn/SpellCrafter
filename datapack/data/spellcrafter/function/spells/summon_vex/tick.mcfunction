#> [tick] as vex, at @s

scoreboard players operation $rem spellcrafter.tmp = @s spellcrafter.age
scoreboard players operation $rem spellcrafter.tmp %= #100 spellcrafter.math

execute unless score $rem spellcrafter.tmp matches 0 run return 0

execute store result score $random spellcrafter.tmp run random value 0..10
scoreboard players operation @s spellcrafter.age -= $random spellcrafter.tmp

function spellcrafter:spells/summon_vex/anger

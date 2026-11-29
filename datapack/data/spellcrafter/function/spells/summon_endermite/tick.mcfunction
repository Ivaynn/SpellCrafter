#> [tick] as endermite, at @s


# One garanteed teleport trigger right after spawning
execute if score @s spellcrafter.age matches 595 run function spellcrafter:spells/summon_endermite/teleport


# Every X seconds, has a Y chance of triggering again
scoreboard players operation $rem spellcrafter.tmp = @s spellcrafter.age
scoreboard players operation $rem spellcrafter.tmp %= #20 spellcrafter.math

execute unless score $rem spellcrafter.tmp matches 0 run return 0

execute store result score $random spellcrafter.tmp run random value 1..3
execute unless score $random spellcrafter.tmp matches 1 run return 0


# Teleport
function spellcrafter:spells/summon_endermite/teleport


# Random offset for the next trigger
execute store result score $random spellcrafter.tmp run random value 0..8
scoreboard players operation @s spellcrafter.age -= $random spellcrafter.tmp

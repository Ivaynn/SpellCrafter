#> as projectile, on summon, at @s
# instant cast


execute if score $spell.summon_sulfur spellcrafter.tmp matches 27.. run scoreboard players set $spell.summon_sulfur spellcrafter.tmp 27

scoreboard players operation $iter spellcrafter.tmp = $spell.summon_sulfur spellcrafter.tmp
execute align xyz positioned ~.5 ~ ~.5 summon minecraft:sulfur_cube run function spellcrafter:spells/summon_sulfur/as_sulfur
playsound minecraft:entity.sulfur_cube.jump player @a[distance=..100] ~ ~ ~ 1 1

scoreboard players set $spell.summon_sulfur spellcrafter.tmp 0

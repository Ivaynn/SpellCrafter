#> [tick] as guardian, at @s


# Stop the random jumps
execute if predicate spellcrafter:on_ground run function spellcrafter:spells/summon_guardian/on_ground


# Every X seconds...
scoreboard players operation $rem spellcrafter.tmp = @s spellcrafter.age
scoreboard players operation $rem spellcrafter.tmp %= #40 spellcrafter.math
execute unless score $rem spellcrafter.tmp matches 0 run return 0


# Look at the nearest target
scoreboard players operation $id spellcrafter.tmp = @s spellcrafter.id
scoreboard players set $has_target spellcrafter.tmp 0
execute at @s anchored feet positioned ~ ~0.75 ~ store result score $has_target spellcrafter.tmp facing entity @e[limit=1,sort=nearest,distance=1..30,type=!#spellcrafter:untargetable,tag=!spellcrafter.untargetable,tag=!spellcrafter.spectator,type=#spellcrafter:caster,tag=spellcrafter.caster,predicate=!spellcrafter:match_id] eyes run rotate @s ~ ~


# If no target, stop movement
execute unless score $has_target spellcrafter.tmp matches 1 run return run data modify entity @s Motion set value [0.0d, 0.0d, 0.0d]


# If there's a target, dash to it
execute store result score $x0 spellcrafter.tmp run data get entity @s Pos[0] 10
execute store result score $y0 spellcrafter.tmp run data get entity @s Pos[1] 10
execute store result score $z0 spellcrafter.tmp run data get entity @s Pos[2] 10

execute at @s positioned ^ ^ ^5 summon minecraft:marker run function spellcrafter:spells/summon_guardian/as_marker

scoreboard players operation $x1 spellcrafter.tmp -= $x0 spellcrafter.tmp
scoreboard players operation $y1 spellcrafter.tmp -= $y0 spellcrafter.tmp
scoreboard players operation $z1 spellcrafter.tmp -= $z0 spellcrafter.tmp

execute store result entity @s Motion[0] double 0.007 run scoreboard players get $x1 spellcrafter.tmp
execute store result entity @s Motion[1] double 0.007 run scoreboard players get $y1 spellcrafter.tmp
execute store result entity @s Motion[2] double 0.007 run scoreboard players get $z1 spellcrafter.tmp


# Effects
execute rotated as @s run particle minecraft:cloud ^ ^.5 ^-1 0.1 0.1 0.1 0.05 10 normal @a[distance=..100]
playsound minecraft:entity.guardian.ambient player @a[distance=..100] ~ ~ ~ 1 1.5

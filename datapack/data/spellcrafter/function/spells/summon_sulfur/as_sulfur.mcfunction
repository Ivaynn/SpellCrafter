#> execute summon (sulfur_cube) at the projectile's position
#> recursive (limited by score "$iter spellcrafter.tmp")


# Tag, despawn timer
tag @s add spellcrafter.summon
scoreboard players set @s spellcrafter.age 200
effect give @s minecraft:resistance infinite 100 true


# Smithed
tag @s add smithed.entity


# Small cube to prevent shears/buckets to get the block inside for free
data merge entity @s {invulnerable_time:2,DeathLootTable:"spellcrafter:empty",PersistenceRequired:1b,Age:-24000,AgeLocked:1b,Size:0,attributes:[{id:"minecraft:scale",base:1.5}]}


# Change block with number of stacks
execute if score $spell.summon_sulfur spellcrafter.tmp matches 1 run data remove entity @s equipment.body
execute if score $spell.summon_sulfur spellcrafter.tmp matches 2 run data merge entity @s {equipment:{body:{id:"minecraft:oak_planks",count:1b}}}
execute if score $spell.summon_sulfur spellcrafter.tmp matches 3 run data merge entity @s {equipment:{body:{id:"minecraft:white_wool",count:1b}}}
execute if score $spell.summon_sulfur spellcrafter.tmp matches 4 run data merge entity @s {equipment:{body:{id:"minecraft:packed_ice",count:1b}}}
execute if score $spell.summon_sulfur spellcrafter.tmp matches 5.. run data merge entity @s {equipment:{body:{id:"minecraft:magma_block",count:1b}}}


# Get random motion nudge
execute store result entity @s Motion[0] double 0.01 run random value -50..50
execute store result entity @s Motion[1] double 0.01 run random value 20..60
execute store result entity @s Motion[2] double 0.01 run random value -50..50


# Get custom name
data modify storage spellcrafter:tmp summon.name set value []
execute summon minecraft:text_display run function spellcrafter:spells/summon_sulfur/owner_name
data modify entity @s CustomName set from storage spellcrafter:tmp summon.name


# Get caster's id
scoreboard players operation @s spellcrafter.id = $id spellcrafter.tmp
function spellcrafter:as_summon/check_limit/init


# Next iteration
scoreboard players remove $iter spellcrafter.tmp 1
execute if score $iter spellcrafter.tmp matches 1.. align xyz positioned ~.5 ~ ~.5 summon minecraft:sulfur_cube run function spellcrafter:spells/summon_sulfur/as_sulfur

#> execute summon (guardian) at the projectile's position


# Tag, despawn timer
tag @s add spellcrafter.summon
tag @s add spellcrafter.spell.summon_guardian
scoreboard players set @s spellcrafter.age 399
effect give @s minecraft:resistance infinite 100 true


# Smithed
tag @s add smithed.entity


# Update entity NBT
data merge entity @s {invulnerable_time:2,DeathLootTable:"spellcrafter:empty",PersistenceRequired:1b,NoGravity:1b,Motion:[0.0d,0.05d,0.0d],attributes:[{id:"minecraft:follow_range",base:0},{id:"minecraft:safe_fall_distance",base:1000},{id:"minecraft:jump_strength",base:0},{id:"minecraft:gravity",base:0}]}


# Get custom name
data modify storage spellcrafter:tmp summon.name set value []
execute summon minecraft:text_display run function spellcrafter:spells/summon_guardian/owner_name
data modify entity @s CustomName set from storage spellcrafter:tmp summon.name


# Get caster's id
scoreboard players operation @s spellcrafter.id = $id spellcrafter.tmp
function spellcrafter:as_summon/check_limit/init

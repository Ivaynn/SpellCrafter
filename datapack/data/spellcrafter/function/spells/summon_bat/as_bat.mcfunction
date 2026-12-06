#> execute summon (bat) at the projectile's position


# Tag, despawn timer
tag @s add spellcrafter.summon
tag @s add spellcrafter.spell.summon_bat
scoreboard players set @s spellcrafter.age 400


# Smithed
tag @s add smithed.entity


# Update entity NBT
data merge entity @s {invulnerable_time:2,DeathLootTable:"spellcrafter:empty",PersistenceRequired:1b}


# Get custom name
data modify storage spellcrafter:tmp summon.name set value []
execute summon minecraft:text_display run function spellcrafter:spells/summon_bat/owner_name
data modify entity @s CustomName set from storage spellcrafter:tmp summon.name


# Get caster's id
scoreboard players operation @s spellcrafter.id = $id spellcrafter.tmp
function spellcrafter:as_summon/check_limit/init

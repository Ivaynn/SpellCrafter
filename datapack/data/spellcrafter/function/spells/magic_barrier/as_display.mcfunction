#> execute summon (item_display) at the projectile's position


# Tag, invulnerability timer, despawn timer
tag @s add spellcrafter.summon
tag @s add spellcrafter.spell.magic_barrier
scoreboard players set @s spellcrafter.cooldown 0
scoreboard players set @s spellcrafter.age 400
scoreboard players set @s spellcrafter.blind 4


# Smithed
tag @s add smithed.entity
tag @s add smithed.strict


# Get caster's id
scoreboard players operation @s spellcrafter.id = $id spellcrafter.tmp
function spellcrafter:as_summon/check_limit/init


# Get projectile's rotation
tp @s ~ ~ ~ ~ ~
#execute rotated as @e[limit=1,type=#spellcrafter:caster,tag=spellcrafter.caster,predicate=spellcrafter:match_id] run tp @s ~ ~ ~ ~ ~


# Update entity NBT
data merge entity @s {item:{id:"minecraft:purple_stained_glass_pane"},brightness:{sky:15,block:15},billboard:"fixed",transformation:{scale:[2.0f,2.0f,2.0f]}}

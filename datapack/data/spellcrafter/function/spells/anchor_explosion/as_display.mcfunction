#> execute summon (block_display) at the projectile's position


# Tag, invulnerability timer, despawn timer
tag @s add spellcrafter.summon
tag @s add spellcrafter.spell.anchor_explosion
scoreboard players set @s spellcrafter.cooldown 0
scoreboard players set @s spellcrafter.age 100


# Smithed
tag @s add smithed.entity
tag @s add smithed.strict


# Get caster's id
scoreboard players operation @s spellcrafter.id = $id spellcrafter.tmp
function spellcrafter:as_summon/check_limit/init


# Update entity NBT
data merge entity @s {block_state:{id:"minecraft:respawn_anchor", properties:{charges:"0"}},billboard:"fixed",transformation:{translation:[-0.5f,0f,-0.5f]}}

#> executed every tick, if score #tick is 1..


# Count projectiles check threshold and avoid lag
scoreboard players set $projectile_count spellcrafter.tmp 0
scoreboard players add $gametime spellcrafter.tmp 1


# Tick functions for different types of entities
execute as @a at @s run function spellcrafter:as_player/tick
execute as @e[type=minecraft:marker,tag=spellcrafter.projectile] at @s run function spellcrafter:as_projectile/tick
execute as @e[type=#spellcrafter:caster,type=!minecraft:player,tag=spellcrafter.caster] at @s run function spellcrafter:as_caster/nonplayer/tick
execute as @e[type=#spellcrafter:summon,tag=spellcrafter.summon] at @s run function spellcrafter:as_summon/tick
execute as @e[type=minecraft:item_display,tag=spellcrafter.table] at @s run function spellcrafter:as_table/tick
execute as @e[type=minecraft:allay,tag=spellcrafter.target_dummy] at @s run function spellcrafter:as_target_dummy/tick
execute as @e[type=minecraft:text_display,tag=spellcrafter.dummy_text] at @s run function spellcrafter:as_target_dummy/text/tick
execute as @e[type=minecraft:marker,tag=spellcrafter.egg] at @s run function spellcrafter:egg/init


# Projectile cap
execute if score $projectile_count spellcrafter.tmp > projectile_cap spellcrafter.options run function spellcrafter:as_projectile/clear/cap_reached


# Convert vanilla entities
execute if score caster_convert spellcrafter.options matches 1..3 run function spellcrafter:as_caster/nonplayer/convert/tick

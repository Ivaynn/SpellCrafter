#> as target (any entity)


# (removed) If this entity is on damage cooldown, re-schedule this
# scoreboard players set $hurt_time spellcrafter.tmp 0
# execute store result score $hurt_time spellcrafter.tmp run data get entity @s HurtTime
# execute if score $hurt_time spellcrafter.tmp matches 1.. run return run schedule function spellcrafter:damage/scheduled 1t replace


# Heal first
execute if score @s spellcrafter.heal matches 1.. run function spellcrafter:damage/heal/init


# Check if there's damage
execute unless score @s spellcrafter.damage matches 1.. run return 0


# Get damage source
scoreboard players operation $id spellcrafter.tmp = @s spellcrafter.damage_src
execute unless score @s spellcrafter.damage_src matches 1.. run scoreboard players operation @s spellcrafter.damage_src = @s spellcrafter.id


# Max damage
execute if score @s spellcrafter.damage matches 1001.. run scoreboard players set @s spellcrafter.damage 1000
execute if score @s spellcrafter.damage matches 1000 if entity @s[tag=spellcrafter.target_dummy] run advancement grant @a[limit=1,tag=spellcrafter.caster,predicate=spellcrafter:match_id] only spellcrafter:progression/damage_1k


# Damage with lookup table
execute if score @s spellcrafter.damage matches 1..10 run function spellcrafter:damage/lookup/d10
execute if score @s spellcrafter.damage matches 11..20 run function spellcrafter:damage/lookup/d20
execute if score @s spellcrafter.damage matches 21..30 run function spellcrafter:damage/lookup/d30
execute if score @s spellcrafter.damage matches 31..40 run function spellcrafter:damage/lookup/d40
execute if score @s spellcrafter.damage matches 41..50 run function spellcrafter:damage/lookup/d50
execute if score @s spellcrafter.damage matches 51..60 run function spellcrafter:damage/lookup/d60
execute if score @s spellcrafter.damage matches 61..70 run function spellcrafter:damage/lookup/d70
execute if score @s spellcrafter.damage matches 71..80 run function spellcrafter:damage/lookup/d80
execute if score @s spellcrafter.damage matches 81..90 run function spellcrafter:damage/lookup/d90
execute if score @s spellcrafter.damage matches 91..100 run function spellcrafter:damage/lookup/d100

execute if score @s spellcrafter.damage matches 101..200 run function spellcrafter:damage/lookup/d200
execute if score @s spellcrafter.damage matches 201..300 run function spellcrafter:damage/lookup/d300
execute if score @s spellcrafter.damage matches 301..400 run function spellcrafter:damage/lookup/d400
execute if score @s spellcrafter.damage matches 401..500 run function spellcrafter:damage/lookup/d500
execute if score @s spellcrafter.damage matches 501..600 run function spellcrafter:damage/lookup/d600
execute if score @s spellcrafter.damage matches 601..700 run function spellcrafter:damage/lookup/d700
execute if score @s spellcrafter.damage matches 701..800 run function spellcrafter:damage/lookup/d800
execute if score @s spellcrafter.damage matches 801..900 run function spellcrafter:damage/lookup/d900
execute if score @s spellcrafter.damage matches 901..1000 run function spellcrafter:damage/lookup/d1000


# Clear stored damage
scoreboard players set @s spellcrafter.damage 0
scoreboard players set @s spellcrafter.damage_src 0

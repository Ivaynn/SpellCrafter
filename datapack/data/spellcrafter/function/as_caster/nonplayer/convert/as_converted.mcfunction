#> as new caster, at @s


# Early exit if this has things that are not allowed in a caster
execute if data entity @s CustomName run return 0
execute if data entity @s drop_chances.mainhand run return 0
execute if entity @s[type=minecraft:piglin] if data entity @s {IsBaby:1b} run return 0


# Get caster tier from entity type
scoreboard players set $gen.tier spellcrafter.tmp 0
execute as @s[type=#spellcrafter:caster_tier/tier_1] run scoreboard players set $gen.tier spellcrafter.tmp 1
execute as @s[type=#spellcrafter:caster_tier/tier_2] run scoreboard players set $gen.tier spellcrafter.tmp 2
execute as @s[type=#spellcrafter:caster_tier/tier_3] run scoreboard players set $gen.tier spellcrafter.tmp 3
execute as @s[type=#spellcrafter:caster_tier/tier_4] run scoreboard players set $gen.tier spellcrafter.tmp 4
execute as @s[type=#spellcrafter:caster_tier/tier_5] run scoreboard players set $gen.tier spellcrafter.tmp 5
execute unless score $gen.tier spellcrafter.tmp matches 1..5 run return 0


# Get mana and wand from caster tier
execute if score $gen.tier spellcrafter.tmp matches 1 store result score @s spellcrafter.max_mana run random value 1000..3000
execute if score $gen.tier spellcrafter.tmp matches 2 store result score @s spellcrafter.max_mana run random value 4000..8000
execute if score $gen.tier spellcrafter.tmp matches 3 store result score @s spellcrafter.max_mana run random value 10000..15000
execute if score $gen.tier spellcrafter.tmp matches 4 store result score @s spellcrafter.max_mana run random value 20000..35000
execute if score $gen.tier spellcrafter.tmp matches 5 store result score @s spellcrafter.max_mana run random value 40000..50000

scoreboard players set @s spellcrafter.mana 0
scoreboard players operation @s spellcrafter.mana_reg = @s spellcrafter.max_mana
scoreboard players operation @s spellcrafter.mana_reg /= #100 spellcrafter.math


# Get wand with the caster's tier
execute summon minecraft:item_display run function spellcrafter:wand_generator/as_item
item replace entity @s weapon from entity @e[limit=1,distance=..0.001,type=minecraft:item_display,tag=spellcrafter.gen] contents
kill @e[limit=1,distance=..0.001,type=minecraft:item_display,tag=spellcrafter.gen]


# Get tags
tag @s add spellcrafter.caster
tag @s add smithed.entity


# Make health 200% of initial
attribute @s minecraft:max_health modifier add spellcrafter:caster_health 1.0 add_multiplied_total
execute store result entity @s Health float 1 run attribute @s minecraft:max_health get 1


# Increase how far they can see targets
attribute @s minecraft:follow_range modifier add spellcrafter:caster_range 30 add_value


# The wand always drops and can't be swapped
data merge entity @s {drop_chances:{mainhand:1000000},CanPickUpLoot:false}


# Effects
playsound minecraft:block.beacon.power_select hostile @a[distance=..30] ~ ~ ~ 1 0.85
particle dragon_breath ~ ~1 ~ .4 .7 .4 0.01 25

#> advancement reward (of any spell collection unlock)
function spellcrafter:as_player/events/update_collection/update_roots


# Init
scoreboard players set $collection.total spellcrafter.tmp 0

scoreboard players set $collection.projectile spellcrafter.tmp 0
scoreboard players set $collection.modifier spellcrafter.tmp 0
scoreboard players set $collection.instant spellcrafter.tmp 0
scoreboard players set $collection.special spellcrafter.tmp 0

scoreboard players set $collection.tier_5 spellcrafter.tmp 0


# Count unlocked spell stats
function spellcrafter:as_player/events/update_collection/table


# Count total
scoreboard players operation $collection.total spellcrafter.tmp += $collection.projectile spellcrafter.tmp
scoreboard players operation $collection.total spellcrafter.tmp += $collection.modifier spellcrafter.tmp
scoreboard players operation $collection.total spellcrafter.tmp += $collection.instant spellcrafter.tmp
scoreboard players operation $collection.total spellcrafter.tmp += $collection.special spellcrafter.tmp


# Progression advancements based on total unlocked spells
execute if score $collection.total spellcrafter.tmp matches 1.. run advancement grant @s only spellcrafter:progression/spells_first
execute if score $collection.total spellcrafter.tmp matches 25.. run advancement grant @s only spellcrafter:progression/spells_25
execute if score $collection.total spellcrafter.tmp matches 50.. run advancement grant @s only spellcrafter:progression/spells_50
execute if score $collection.total spellcrafter.tmp matches 75.. run advancement grant @s only spellcrafter:progression/spells_75
execute if score $collection.total spellcrafter.tmp matches 100.. run advancement grant @s only spellcrafter:progression/spells_100
execute if score $collection.total spellcrafter.tmp matches 125.. run advancement grant @s only spellcrafter:progression/spells_125


# Progression advancements based on spell type
execute if score $collection.tier_5 spellcrafter.tmp matches 1.. run advancement grant @s only spellcrafter:progression/spells_tier_5
execute if score $collection.projectile spellcrafter.tmp matches 1.. if score $collection.modifier spellcrafter.tmp matches 1.. if score $collection.instant spellcrafter.tmp matches 1.. if score $collection.special spellcrafter.tmp matches 1.. run advancement grant @s only spellcrafter:progression/spells_types

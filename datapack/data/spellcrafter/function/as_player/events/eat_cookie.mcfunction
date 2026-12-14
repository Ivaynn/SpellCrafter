#> advancement reward
advancement revoke @s only spellcrafter:events/eat_cookie

scoreboard players add @s spellcrafter.max_mana 500
scoreboard players add @s spellcrafter.mana_reg 1


# Caps at approx 100k mana (refills in 25sec) -> nearly 2k mana cookies
# There needs to be a limit somewhere, and this is very unlikely to ever be reached
execute if score @s spellcrafter.max_mana matches 1000000.. run scoreboard players set @s spellcrafter.max_mana 1000000
execute if score @s spellcrafter.mana_reg matches 2000.. run scoreboard players set @s spellcrafter.mana_reg 2000


# Advancements
advancement grant @s only spellcrafter:progression/eat_cookie
execute if score @s spellcrafter.max_mana matches 10000.. run advancement grant @s only spellcrafter:progression/mana_1k
execute if score @s spellcrafter.max_mana matches 90000.. run advancement grant @s only spellcrafter:progression/power_level
execute if score @s spellcrafter.max_mana matches 1000000.. run advancement grant @s only spellcrafter:progression/max_mana

#> [tick] as player, at @s


# Init
scoreboard players set $actionbar.wand_mana spellcrafter.tmp 0


# Use the cache lookup to avoid reading item data every tick
execute if score $holding_wand spellcrafter.tmp matches 1 run function spellcrafter:as_caster/player/actionbar/get_cache/wand_mana

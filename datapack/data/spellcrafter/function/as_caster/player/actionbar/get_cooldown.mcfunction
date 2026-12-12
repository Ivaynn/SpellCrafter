#> [tick] as player, at @s


# Init
scoreboard players set $actionbar.cooldown spellcrafter.tmp 0


# If we're using shared cooldowns, just get the scoreboard
execute if score shared_cooldowns spellcrafter.options matches 1 run scoreboard players operation $actionbar.cooldown spellcrafter.tmp = @s spellcrafter.cooldown


# If we're using item cooldowns, use the cache lookup to avoid reading item data every tick
execute unless score shared_cooldowns spellcrafter.options matches 1 if score $holding_wand spellcrafter.tmp matches 1 run function spellcrafter:as_caster/player/actionbar/get_cache/cooldown


# If the global cooldown is greater than the item cooldown, the global one is used
execute if score $actionbar.cooldown spellcrafter.tmp < @s spellcrafter.cooldown run scoreboard players operation $actionbar.cooldown spellcrafter.tmp = @s spellcrafter.cooldown

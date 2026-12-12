#> [tick] as player, at @s


# Use the cached value if available (fast)
execute if score @s spellcrafter.cache.wand_mana matches 0.. run return run scoreboard players operation $actionbar.wand_mana spellcrafter.tmp = @s spellcrafter.cache.wand_mana


# Get the real value (slow) and save it on cache for next tick
execute store result score $actionbar.wand_mana spellcrafter.tmp run data get entity @s SelectedItem.components."minecraft:custom_data".spellcrafter.wand.mana
scoreboard players operation @s spellcrafter.cache.wand_mana = $actionbar.wand_mana spellcrafter.tmp

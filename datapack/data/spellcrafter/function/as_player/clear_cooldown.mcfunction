
scoreboard players set @s spellcrafter.cooldown 0
scoreboard players set @s spellcrafter.cache.cooldown -1
execute if predicate spellcrafter:holding_wand run item modify entity @s weapon spellcrafter:wand/clear_cooldown

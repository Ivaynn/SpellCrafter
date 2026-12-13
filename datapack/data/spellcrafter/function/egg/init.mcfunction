#> as marker, at @s

execute as @s[tag=spellcrafter.egg.table] align xyz positioned ~.5 ~ ~.5 run function spellcrafter:egg/table
execute as @s[tag=spellcrafter.egg.dummy] run function spellcrafter:egg/dummy
execute as @s[tag=spellcrafter.egg.trader] run function spellcrafter:egg/trader

kill @s[type=minecraft:marker]

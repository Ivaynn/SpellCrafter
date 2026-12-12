#> as projectile, at @s

execute positioned ^.2 ^.2 ^ if block ~ ~ ~ #spellcrafter:mineable_drill align xyz positioned ~.5 ~.5 ~.5 unless entity @e[distance=..0.5,tag=smithed.block,tag=!spellcrafter.block] run setblock ~ ~ ~ minecraft:air destroy
execute positioned ^.2 ^-.2 ^ if block ~ ~ ~ #spellcrafter:mineable_drill align xyz positioned ~.5 ~.5 ~.5 unless entity @e[distance=..0.5,tag=smithed.block,tag=!spellcrafter.block] run setblock ~ ~ ~ minecraft:air destroy
execute positioned ^-.2 ^.2 ^ if block ~ ~ ~ #spellcrafter:mineable_drill align xyz positioned ~.5 ~.5 ~.5 unless entity @e[distance=..0.5,tag=smithed.block,tag=!spellcrafter.block] run setblock ~ ~ ~ minecraft:air destroy
execute positioned ^-.2 ^-.2 ^ if block ~ ~ ~ #spellcrafter:mineable_drill align xyz positioned ~.5 ~.5 ~.5 unless entity @e[distance=..0.5,tag=smithed.block,tag=!spellcrafter.block] run setblock ~ ~ ~ minecraft:air destroy

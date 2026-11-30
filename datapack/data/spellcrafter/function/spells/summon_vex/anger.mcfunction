#> as vex, at @s


# Re-trigger anger
scoreboard players operation $id spellcrafter.tmp = @s spellcrafter.id
damage @s 0.01 minecraft:generic by @e[distance=..40,limit=1,sort=nearest,type=!#spellcrafter:untargetable,tag=!spellcrafter.untargetable,tag=!spellcrafter.spectator,predicate=!spellcrafter:match_id]


# Effects
execute at @s run playsound minecraft:entity.evoker.prepare_summon hostile @a[distance=..100] ~ ~ ~ 0.2 2
particle minecraft:dust{color:[0.4,0.1,0.1],scale:1.25} ~ ~.5 ~ 0.3 0.3 0.3 0.5 15 normal @a[distance=..100]

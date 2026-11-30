#> as endermite, at @s


# Damage self to re-trigger anger
scoreboard players operation $id spellcrafter.tmp = @s spellcrafter.id
damage @s 0.01 minecraft:generic by @e[distance=..40,limit=1,sort=nearest,type=!#spellcrafter:untargetable,tag=!spellcrafter.untargetable,tag=!spellcrafter.spectator,predicate=!spellcrafter:match_id]


# Teleport somewhere nearby - if it's too far, cancel
execute positioned ^ ^ ^6 run spreadplayers ~ ~ 1 4 false @s
execute unless entity @s[distance=..10] run return run tp @s ~ ~ ~


# Effects
execute at @s run playsound minecraft:entity.enderman.teleport player @a[distance=..100] ~ ~ ~ 0.5 1.6

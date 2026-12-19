#> any

scoreboard players set $count spellcrafter.tmp 0
execute as @e[type=minecraft:marker,tag=spellcrafter.projectile] run function spellcrafter:as_projectile/clear/as_projectile
tellraw @s ["",{text:"> ",color:"gold",bold:true},{text:"Removed ",color:"gray"},{score:{name:"$count",objective:"spellcrafter.tmp"},color:"gray"},{text:" projectiles",color:"gray"}]

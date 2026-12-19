#> as server

function spellcrafter:as_projectile/clear/init
execute if score warnings spellcrafter.options matches 1 run tellraw @a ["",{text:"[WARNING] ",color:"gold"},{text:"Projectile cap reached! Removed ",color:"gray"},{score:{name:"$count",objective:"spellcrafter.tmp"},color:"gray"},{text:" projectiles",color:"gray"}]

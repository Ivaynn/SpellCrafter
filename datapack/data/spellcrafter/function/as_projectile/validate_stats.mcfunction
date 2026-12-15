#> as projectile, at @s


# 2000 age is equivalent to 500 blocks
execute if score @s spellcrafter.age matches 2001.. run scoreboard players set @s spellcrafter.age 2000

# speed can be negative when going back (boomerang, reverse)
execute if score @s spellcrafter.speed matches 1001.. run scoreboard players set @s spellcrafter.speed 1000
execute if score @s spellcrafter.speed matches ..-1001 run scoreboard players set @s spellcrafter.speed -1000

# per-projectile damage cap
execute if score @s spellcrafter.damage matches 1001.. run scoreboard players set @s spellcrafter.damage 1000

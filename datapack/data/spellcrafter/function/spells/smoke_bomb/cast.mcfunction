#> as projectile, on summon, at @s
# instant cast


# Effects
particle minecraft:campfire_cosy_smoke ~ ~ ~ .7 .7 .7 0.025 25 force @a[distance=..100]
particle minecraft:campfire_cosy_smoke ~ ~ ~ .7 .7 .7 0.025 50 normal @a[distance=..100]
playsound minecraft:block.fire.extinguish player @a[distance=..100] ~ ~ ~ 2 0.7


# Apply effect
effect give @e[distance=..4,type=!#spellcrafter:untargetable,tag=!spellcrafter.untargetable,tag=!spellcrafter.spectator,tag=!smithed.strict] minecraft:invisibility 4 0 false

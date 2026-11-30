#> as projectile, on summon, at @s
# instant cast


# Summon entity
execute align xyz positioned ~.5 ~.08 ~.5 summon minecraft:guardian run function spellcrafter:spells/summon_guardian/as_guardian
playsound minecraft:entity.guardian.ambient player @a[distance=..100] ~ ~ ~ 1 1

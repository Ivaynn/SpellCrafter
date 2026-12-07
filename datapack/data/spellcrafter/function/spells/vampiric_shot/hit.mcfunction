#> as projectile, at @s
# projectile hit


# Damage target
scoreboard players operation $id spellcrafter.tmp = @s spellcrafter.id
scoreboard players operation $damage spellcrafter.tmp = @s spellcrafter.damage
scoreboard players operation $blind spellcrafter.tmp = @s spellcrafter.blind

scoreboard players set $success spellcrafter.tmp 0
execute if score $damage spellcrafter.tmp matches 1.. positioned ~-0.5 ~-0.5 ~-0.5 as @e[dx=0,dy=0,dz=0,type=!#spellcrafter:untargetable,tag=!spellcrafter.untargetable] if function spellcrafter:damage/from_projectile run scoreboard players set $success spellcrafter.tmp 1


# If a target is hit, heal caster
execute unless score $success spellcrafter.tmp matches 1.. run return 0
scoreboard players add @e[limit=1,type=#spellcrafter:caster,tag=spellcrafter.caster,tag=!spellcrafter.spectator,predicate=spellcrafter:match_id] spellcrafter.heal 4
schedule function spellcrafter:damage/scheduled 1t


# Effects
playsound minecraft:entity.phantom.bite player @a[distance=..100] ~ ~ ~ 2 0.8

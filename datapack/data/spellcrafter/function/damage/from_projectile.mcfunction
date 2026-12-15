#> as target (any entity)
# score "$id spellcrafter.tmp" must have the caster's id
# score "$damage spellcrafter.tmp" must have the damage to deal

execute if score @s spellcrafter.id = $id spellcrafter.tmp run advancement grant @s[type=minecraft:player,tag=!spellcrafter.spectator] only spellcrafter:progression/hit_self

execute if score $spell.safe_shot spellcrafter.tmp matches 1 if score @s spellcrafter.id = $id spellcrafter.tmp run return 0
return run function spellcrafter:damage/add

#> as target (any entity)
# score "$id spellcrafter.tmp" must have the caster's id
# score "$damage spellcrafter.tmp" must have the damage to deal


# Check if this entity is untargetable
execute unless entity @s[type=!#spellcrafter:untargetable,tag=!spellcrafter.untargetable,tag=!spellcrafter.spectator] run return 0


# Check if this entity is the caster
execute unless score damage_caster spellcrafter.options matches 1 if score @s spellcrafter.id = $id spellcrafter.tmp run return 0
# execute if score $spell.safe_shot spellcrafter.tmp matches 1 if score @s spellcrafter.id = $id spellcrafter.tmp run return 0


# Check if damage value is valid
execute unless score $damage spellcrafter.tmp matches 1.. run return 0


# Advancement: self damage
execute if score @s spellcrafter.id = $id spellcrafter.tmp run advancement grant @s[type=minecraft:player] only spellcrafter:progression/hit_self


# Save damage source
scoreboard players operation @s spellcrafter.damage_src = $id spellcrafter.tmp


# Damage
scoreboard players operation @s spellcrafter.damage += $damage spellcrafter.tmp


# Schedule damage event
schedule function spellcrafter:damage/scheduled 1t replace
return 1

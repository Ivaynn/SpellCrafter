#> as projectile, on summon, at @s
#> recursive function (limited by length of storage "spellcrafter:tmp wand.spells")
# storage "spellcrafter:tmp wand.spells" must have the spell list


# If there are no more spells, the chain ends without a projectile
execute unless data storage spellcrafter:tmp wand.spells[0] run return run function spellcrafter:as_projectile/last_spell


# Put the next spell of the chain in score "$spell spellcrafter.tmp"
scoreboard players set $spell spellcrafter.tmp 0
execute store result score $spell spellcrafter.tmp run data get storage spellcrafter:tmp wand.spells[0]


# Special case: spells that turn into other spells (echo variants)
execute if score $spell spellcrafter.tmp matches 50 run function spellcrafter:spells/echo/cast
execute if score $spell spellcrafter.tmp matches 96 run function spellcrafter:spells/chaotic_echo/cast
execute if score $spell spellcrafter.tmp matches 93 run function spellcrafter:spells/final_echo/cast
execute unless score $spell spellcrafter.tmp matches 1.. run return -1


# Special case: stackable projectile
execute if score $spell.resonant_pulse spellcrafter.tmp matches 1.. unless score $spell spellcrafter.tmp matches 60 run return run function spellcrafter:spells/resonant_pulse/projectile


# Remove current spell from queue
data remove storage spellcrafter:tmp wand.spells[0]


# Spells that have consecutive copies stack: they trigger after the last copy
execute if score $spell.summon_slime spellcrafter.tmp matches 1.. unless score $spell spellcrafter.tmp matches 35 run function spellcrafter:spells/summon_slime/summon
execute if score $spell.summon_magma spellcrafter.tmp matches 1.. unless score $spell spellcrafter.tmp matches 75 run function spellcrafter:spells/summon_magma/summon
execute if score $spell.summon_sulfur spellcrafter.tmp matches 1.. unless score $spell spellcrafter.tmp matches 131 run function spellcrafter:spells/summon_sulfur/summon
execute if score $spell.summon_crystal spellcrafter.tmp matches 1.. unless score $spell spellcrafter.tmp matches 24 run function spellcrafter:spells/summon_crystal/summon
execute if score $spell.healing_crystal spellcrafter.tmp matches 1.. unless score $spell spellcrafter.tmp matches 119 run function spellcrafter:spells/healing_crystal/summon
execute if score $spell.chaotic_crystal spellcrafter.tmp matches 1.. unless score $spell spellcrafter.tmp matches 120 run function spellcrafter:spells/chaotic_crystal/summon


# Projectiles (return)
execute if score $spell spellcrafter.tmp matches 1 run return run function spellcrafter:spells/magic_missile/projectile
execute if score $spell spellcrafter.tmp matches 2 run return run function spellcrafter:spells/fireball/projectile
execute if score $spell spellcrafter.tmp matches 3 run return run function spellcrafter:spells/laser/projectile
execute if score $spell spellcrafter.tmp matches 30 run return run function spellcrafter:spells/revealing_bolt/projectile
execute if score $spell spellcrafter.tmp matches 31 run return run function spellcrafter:spells/arcane_reaper/projectile
execute if score $spell spellcrafter.tmp matches 39 run return run function spellcrafter:spells/shulker_bullet/projectile
execute if score $spell spellcrafter.tmp matches 46 run return run function spellcrafter:spells/null_shot/projectile
execute if score $spell spellcrafter.tmp matches 53 run return run function spellcrafter:spells/poison_dart/projectile
execute if score $spell spellcrafter.tmp matches 57 run return run function spellcrafter:spells/freezing_bolt/projectile
execute if score $spell spellcrafter.tmp matches 58 run return run function spellcrafter:spells/drill/projectile
# 60 -> resonant_pulse -> special cast
execute if score $spell spellcrafter.tmp matches 63 run return run function spellcrafter:spells/boomerang/projectile
execute if score $spell spellcrafter.tmp matches 65 run return run function spellcrafter:spells/kinetic_bolt/projectile
execute if score $spell spellcrafter.tmp matches 78 run return run function spellcrafter:spells/bouncy_laser/projectile
execute if score $spell spellcrafter.tmp matches 79 run return run function spellcrafter:spells/crystal_laser/projectile
execute if score $spell spellcrafter.tmp matches 80 run return run function spellcrafter:spells/lightning_bolt/projectile
execute if score $spell spellcrafter.tmp matches 91 run return run function spellcrafter:spells/wither_blast/projectile
execute if score $spell spellcrafter.tmp matches 94 run return run function spellcrafter:spells/big_drill/projectile
execute if score $spell spellcrafter.tmp matches 98 run return run function spellcrafter:spells/vampiric_shot/projectile
execute if score $spell spellcrafter.tmp matches 99 run return run function spellcrafter:spells/drain_bolt/projectile
execute if score $spell spellcrafter.tmp matches 100 run return run function spellcrafter:spells/mirror_shot/projectile
execute if score $spell spellcrafter.tmp matches 101 run return run function spellcrafter:spells/healing_bolt/projectile
execute if score $spell spellcrafter.tmp matches 102 run return run function spellcrafter:spells/soul_link/projectile
execute if score $spell spellcrafter.tmp matches 111 run return run function spellcrafter:spells/delayed_cast/projectile


# Non-projectiles (no return)
scoreboard players set $success spellcrafter.tmp 0
function spellcrafter:as_projectile/cast_np



# If projectile was tagged to be removed, stop here
execute as @s[tag=spellcrafter.kill] run return -1


# Next spell
execute if score $success spellcrafter.tmp matches 0 if score warnings spellcrafter.options matches 1 run tellraw @a ["",{text:"[WARNING] ",color:"gold"},{text:"Invalid spell id from caster #",color:"gray"},{score:{name:"$id",objective:"spellcrafter.tmp"},color:"gray"}]
execute if score $success spellcrafter.tmp matches 1 run return run function spellcrafter:as_projectile/cast

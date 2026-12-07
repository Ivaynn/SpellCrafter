#> as projectile, on summon, at @s
# instant cast


# Summon entity
execute at @e[distance=..5,sort=nearest,type=!#spellcrafter:untargetable,tag=!spellcrafter.untargetable,tag=!spellcrafter.spectator,predicate=!spellcrafter:match_id] run summon minecraft:evoker_fangs ~ ~ ~ {Tags:["spellcrafter.summon","smithed.entity","smithed.strict"]}

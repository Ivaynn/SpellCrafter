#> as non-player, non-allay caster type entity, at @s


# Tag entity to never try again
tag @s add spellcrafter.modified_mob


# caster_convert = 3 -> guaranteed conversion
execute if score caster_convert spellcrafter.options matches 3 run return run function spellcrafter:as_caster/nonplayer/convert/as_converted


# caster_convert = 1 -> rare conversion
execute store result score $random spellcrafter.tmp run random value 0..99
execute if score caster_convert spellcrafter.options matches 1 if score $random spellcrafter.tmp matches 95.. run function spellcrafter:as_caster/nonplayer/convert/as_converted


# caster_convert = 2 -> common conversion
execute if score caster_convert spellcrafter.options matches 2 if score $random spellcrafter.tmp matches 80.. run function spellcrafter:as_caster/nonplayer/convert/as_converted

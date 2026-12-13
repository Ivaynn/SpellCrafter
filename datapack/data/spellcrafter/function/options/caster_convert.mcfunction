
# Toggle 0/1/2/3
scoreboard players add caster_convert spellcrafter.options 1
execute unless score caster_convert spellcrafter.options matches 0..3 run scoreboard players set caster_convert spellcrafter.options 0


# Show updated menu
function spellcrafter:admin/options

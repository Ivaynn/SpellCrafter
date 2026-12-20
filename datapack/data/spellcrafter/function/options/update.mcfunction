#> any

execute unless score damage_caster spellcrafter.options matches 0..1 run scoreboard players set damage_caster spellcrafter.options 1

execute unless score warnings spellcrafter.options matches 0..1 run scoreboard players set warnings spellcrafter.options 0

execute if score projectile_cap spellcrafter.options matches 5001.. run scoreboard players set projectile_cap spellcrafter.options 5000
execute unless score projectile_cap spellcrafter.options matches 0..5000 run scoreboard players set projectile_cap spellcrafter.options 500

execute if score min_cooldown spellcrafter.options matches 201.. run scoreboard players set min_cooldown spellcrafter.options 200
execute unless score min_cooldown spellcrafter.options matches 1..200 run scoreboard players set min_cooldown spellcrafter.options 1

execute unless score dummy_text spellcrafter.options matches 0..2 run scoreboard players set dummy_text spellcrafter.options 1

execute unless score shared_cooldowns spellcrafter.options matches 0..1 run scoreboard players set shared_cooldowns spellcrafter.options 0

execute unless score destructive_spells spellcrafter.options matches 0..1 run scoreboard players set destructive_spells spellcrafter.options 1

execute unless score trader_spawn spellcrafter.options matches 0..3 run scoreboard players set trader_spawn spellcrafter.options 2

execute if score max_summons spellcrafter.options matches 101.. run scoreboard players set max_summons spellcrafter.options 100
execute unless score max_summons spellcrafter.options matches 0..100 run scoreboard players set max_summons spellcrafter.options 25

execute unless score caster_convert spellcrafter.options matches 0..3 run scoreboard players set caster_convert spellcrafter.options 1

#> as player

data modify storage spellcrafter:tmp admin set value {}





# Toggle: Mana
execute if entity @s[tag=spellcrafter.inf_mana] run data modify storage spellcrafter:tmp admin merge value {t_m_lbl: {translate: "options.on"}, t_m_cmd: "tag @s remove spellcrafter.inf_mana"}
execute if entity @s[tag=!spellcrafter.inf_mana] run data modify storage spellcrafter:tmp admin merge value {t_m_lbl: {translate: "options.off"}, t_m_cmd: "tag @s add spellcrafter.inf_mana"}

# Toggle: Cooldown
execute if entity @s[tag=spellcrafter.no_cooldown] run data modify storage spellcrafter:tmp admin merge value {t_c_lbl: {translate: "options.on"}, t_c_cmd: "tag @s remove spellcrafter.no_cooldown"}
execute if entity @s[tag=!spellcrafter.no_cooldown] run data modify storage spellcrafter:tmp admin merge value {t_c_lbl: {translate: "options.off"}, t_c_cmd: "tag @s add spellcrafter.no_cooldown"}

# Toggle: Untargetable
execute if entity @s[tag=spellcrafter.untargetable] run data modify storage spellcrafter:tmp admin merge value {t_u_lbl: {translate: "options.on"}, t_u_cmd: "tag @s remove spellcrafter.untargetable"}
execute if entity @s[tag=!spellcrafter.untargetable] run data modify storage spellcrafter:tmp admin merge value {t_u_lbl: {translate: "options.off"}, t_u_cmd: "tag @s add spellcrafter.untargetable"}

# Toggle: Inventory menu
execute if score @s spellcrafter.inf_page matches 1.. run data modify storage spellcrafter:tmp admin merge value {t_i_lbl: {translate: "options.on"}, t_i_cmd: "function spellcrafter:as_player/inf_spells/toggle/disable"}
execute unless score @s spellcrafter.inf_page matches 1.. run data modify storage spellcrafter:tmp admin merge value {t_i_lbl: {translate: "options.off"}, t_i_cmd: "function spellcrafter:as_player/inf_spells/toggle/enable"}





# Datapack Options: assert ranges
function spellcrafter:options/update

# Datapack Option: Damage Caster
data modify storage spellcrafter:tmp admin.o_dc set value [{id: "0", display: {translate: "options.off"}}, {id: "1", display: {translate: "options.on"}}]
execute unless score damage_caster spellcrafter.options matches 1 run data modify storage spellcrafter:tmp admin.o_dc[0].initial set value true
execute if score damage_caster spellcrafter.options matches 1 run data modify storage spellcrafter:tmp admin.o_dc[1].initial set value true

# Datapack Option: Target Dummy Text
data modify storage spellcrafter:tmp admin.o_dt set value [{id: "0", display: {translate: "spellcrafter.admin.options.dummy_text.floating", fallback: "Floating"}},{id: "1", display: {translate: "spellcrafter.admin.options.dummy_text.chat", fallback: "Chat"}}, {id: "2", display: {translate: "spellcrafter.admin.options.dummy_text.none", fallback: "None"}}]
execute if score dummy_text spellcrafter.options matches 0 run data modify storage spellcrafter:tmp admin.o_dt[0].initial set value true
execute if score dummy_text spellcrafter.options matches 1 run data modify storage spellcrafter:tmp admin.o_dt[1].initial set value true
execute if score dummy_text spellcrafter.options matches 2 run data modify storage spellcrafter:tmp admin.o_dt[2].initial set value true

# Datapack Option: Show Warnings
data modify storage spellcrafter:tmp admin.o_sw set value [{id: "0", display: {translate: "options.off"}}, {id: "1", display: {translate: "options.on"}}]
execute unless score warnings spellcrafter.options matches 1 run data modify storage spellcrafter:tmp admin.o_sw[0].initial set value true
execute if score warnings spellcrafter.options matches 1 run data modify storage spellcrafter:tmp admin.o_sw[1].initial set value true

# Datapack Option: Shared Cooldowns
data modify storage spellcrafter:tmp admin.o_sc set value [{id: "0", display: {translate: "options.off"}}, {id: "1", display: {translate: "options.on"}}]
execute unless score shared_cooldowns spellcrafter.options matches 1 run data modify storage spellcrafter:tmp admin.o_sc[0].initial set value true
execute if score shared_cooldowns spellcrafter.options matches 1 run data modify storage spellcrafter:tmp admin.o_sc[1].initial set value true

# Datapack Option: Destructive Spells
data modify storage spellcrafter:tmp admin.o_ds set value [{id: "0", display: {translate: "options.off"}}, {id: "1", display: {translate: "options.on"}}]
execute unless score destructive_spells spellcrafter.options matches 1 run data modify storage spellcrafter:tmp admin.o_ds[0].initial set value true
execute if score destructive_spells spellcrafter.options matches 1 run data modify storage spellcrafter:tmp admin.o_ds[1].initial set value true

# Datapack Option: Trader Spawning
data modify storage spellcrafter:tmp admin.o_ts set value [{id: "0", display: {translate: "spellcrafter.admin.options.trader_spawn.disabled", fallback: "Disabled"}}, {id: "1", display: {translate: "spellcrafter.admin.options.trader_spawn.low", fallback: "Low"}}, {id: "2", display: {translate: "spellcrafter.admin.options.trader_spawn.medium", fallback: "Medium"}}, {id: "3", display: {translate: "spellcrafter.admin.options.trader_spawn.high", fallback: "High"}}]
execute if score trader_spawn spellcrafter.options matches 0 run data modify storage spellcrafter:tmp admin.o_ts[0].initial set value true
execute if score trader_spawn spellcrafter.options matches 1 run data modify storage spellcrafter:tmp admin.o_ts[1].initial set value true
execute if score trader_spawn spellcrafter.options matches 2 run data modify storage spellcrafter:tmp admin.o_ts[2].initial set value true
execute if score trader_spawn spellcrafter.options matches 3 run data modify storage spellcrafter:tmp admin.o_ts[3].initial set value true

# Datapack Option: Caster Converting
data modify storage spellcrafter:tmp admin.o_cc set value [{id: "0", display: {translate: "spellcrafter.admin.options.caster_convert.disabled", fallback: "Never"}}, {id: "1", display: {translate: "spellcrafter.admin.options.caster_convert.low", fallback: "Rare"}}, {id: "2", display: {translate: "spellcrafter.admin.options.caster_convert.medium", fallback: "Frequent"}}, {id: "3", display: {translate: "spellcrafter.admin.options.caster_convert.high", fallback: "Always"}}]
execute if score caster_convert spellcrafter.options matches 0 run data modify storage spellcrafter:tmp admin.o_cc[0].initial set value true
execute if score caster_convert spellcrafter.options matches 1 run data modify storage spellcrafter:tmp admin.o_cc[1].initial set value true
execute if score caster_convert spellcrafter.options matches 2 run data modify storage spellcrafter:tmp admin.o_cc[2].initial set value true
execute if score caster_convert spellcrafter.options matches 3 run data modify storage spellcrafter:tmp admin.o_cc[3].initial set value true

# Datapack Option: Projectile Cap
execute store result storage spellcrafter:tmp admin.o_pc int 1 run scoreboard players get projectile_cap spellcrafter.options

# Datapack Option: Min Cooldown
execute store result storage spellcrafter:tmp admin.o_mc float 1 run scoreboard players get min_cooldown spellcrafter.options

# Datapack Option: Max Summons
execute store result storage spellcrafter:tmp admin.o_ms int 1 run scoreboard players get max_summons spellcrafter.options





# Run macro with the dialog
data modify storage spellcrafter:tmp admin.save_cmd set value "function spellcrafter:options/save {dc:$(k_dc),dt:$(k_dt),sw:$(k_sw),sc:$(k_sc),ds:$(k_ds),ts:$(k_ts),cc:$(k_cc),pc:$(k_pc),mc:$(k_mc),ms:$(k_ms)}"
function spellcrafter:as_player/dialog/admin_macro with storage spellcrafter:tmp admin

#> as player

data modify storage spellcrafter:tmp admin set value {}

# Toggle Mana
execute if entity @s[tag=spellcrafter.inf_mana] run data modify storage spellcrafter:tmp admin merge value {t_m_lbl: "ON", t_m_cmd: "tag @s remove spellcrafter.inf_mana"}
execute if entity @s[tag=!spellcrafter.inf_mana] run data modify storage spellcrafter:tmp admin merge value {t_m_lbl: "OFF", t_m_cmd: "tag @s add spellcrafter.inf_mana"}

# Toggle Cooldown
execute if entity @s[tag=spellcrafter.no_cooldown] run data modify storage spellcrafter:tmp admin merge value {t_c_lbl: "ON", t_c_cmd: "tag @s remove spellcrafter.no_cooldown"}
execute if entity @s[tag=!spellcrafter.no_cooldown] run data modify storage spellcrafter:tmp admin merge value {t_c_lbl: "OFF", t_c_cmd: "tag @s add spellcrafter.no_cooldown"}

# Toggle Untargetable
execute if entity @s[tag=spellcrafter.untargetable] run data modify storage spellcrafter:tmp admin merge value {t_u_lbl: "ON", t_u_cmd: "tag @s remove spellcrafter.untargetable"}
execute if entity @s[tag=!spellcrafter.untargetable] run data modify storage spellcrafter:tmp admin merge value {t_u_lbl: "OFF", t_u_cmd: "tag @s add spellcrafter.untargetable"}

# Toggle Inventory menu
execute if score @s spellcrafter.inf_page matches 1.. run data modify storage spellcrafter:tmp admin merge value {t_i_lbl: "ON", t_i_cmd: "function spellcrafter:as_player/inf_spells/toggle/disable"}
execute unless score @s spellcrafter.inf_page matches 1.. run data modify storage spellcrafter:tmp admin merge value {t_i_lbl: "OFF", t_i_cmd: "function spellcrafter:as_player/inf_spells/toggle/enable"}




# Run macro with the dialog
function spellcrafter:as_player/dialog/admin_macro with storage spellcrafter:tmp admin

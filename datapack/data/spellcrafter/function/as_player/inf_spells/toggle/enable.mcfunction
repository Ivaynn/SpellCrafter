#> as player


# Initial checks
execute if score @s spellcrafter.inf_page matches 1.. run return run tellraw @s ["",{text:"> ",color:"red", bold:true},{text:"Inventory menu is already enabled",color:"gray"}]
execute if items entity @s inventory.* * run return run tellraw @s ["",{text:"> ",color:"red", bold:true},{text:"Your inventory must be empty to use this!",color:"gray"}]


# Enable
tellraw @s ["",{text:"> ",color:"green", bold:true},{text:"Inventory menu is now enabled",color:"gray"}]
scoreboard players set @s spellcrafter.inf_page 101
function spellcrafter:as_player/inf_spells/update

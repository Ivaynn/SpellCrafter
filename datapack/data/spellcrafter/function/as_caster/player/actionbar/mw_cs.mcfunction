
# Get mana + wand_mana
scoreboard players operation $actionbar.mana spellcrafter.tmp = @s spellcrafter.mana
scoreboard players operation $actionbar.mana spellcrafter.tmp /= #10 spellcrafter.math

function spellcrafter:as_caster/player/actionbar/get_wand_mana


# Get cooldown in seconds
function spellcrafter:as_caster/player/actionbar/get_cooldown

scoreboard players add $actionbar.cooldown spellcrafter.tmp 19
scoreboard players operation $actionbar.cooldown spellcrafter.tmp /= #20 spellcrafter.math


# Display
title @s actionbar ["",{text:"◆ ",color:"aqua"},{score:{name:"$actionbar.mana",objective:"spellcrafter.tmp"},color:"aqua"},{text:" (",color:"aqua"},{score:{name:"$actionbar.wand_mana",objective:"spellcrafter.tmp"},color:"aqua"},{text:")",color:"aqua"},{text:"   ⌚ ",color:"gray"},{score:{name:"$actionbar.cooldown",objective:"spellcrafter.tmp"},color:"gray"}]

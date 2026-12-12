
# Get mana in percentage: "mana_pc" -> [0,100]
scoreboard players operation $actionbar.mana spellcrafter.tmp = @s spellcrafter.mana
scoreboard players operation $actionbar.mana spellcrafter.tmp /= #10 spellcrafter.math

scoreboard players operation $actionbar.max_mana spellcrafter.tmp = @s spellcrafter.max_mana
scoreboard players operation $actionbar.max_mana spellcrafter.tmp /= #10 spellcrafter.math

scoreboard players operation $actionbar.mana_pc spellcrafter.tmp = $actionbar.mana spellcrafter.tmp
scoreboard players operation $actionbar.mana_pc spellcrafter.tmp *= #100 spellcrafter.math
scoreboard players operation $actionbar.mana_pc spellcrafter.tmp /= $actionbar.max_mana spellcrafter.tmp


# Get cooldown in digits: "d0 . d1 d2" -> "1.23"
function spellcrafter:as_caster/player/actionbar/get_cooldown

scoreboard players operation $actionbar.d0 spellcrafter.tmp = $actionbar.cooldown spellcrafter.tmp
scoreboard players operation $actionbar.d0 spellcrafter.tmp /= #20 spellcrafter.math

scoreboard players operation $actionbar.d1 spellcrafter.tmp = $actionbar.cooldown spellcrafter.tmp
scoreboard players operation $actionbar.d1 spellcrafter.tmp %= #20 spellcrafter.math
scoreboard players operation $actionbar.d1 spellcrafter.tmp *= #5 spellcrafter.math

scoreboard players operation $actionbar.d2 spellcrafter.tmp = $actionbar.d1 spellcrafter.tmp
scoreboard players operation $actionbar.d2 spellcrafter.tmp %= #10 spellcrafter.math

scoreboard players operation $actionbar.d1 spellcrafter.tmp /= #10 spellcrafter.math


# Display
execute if score $actionbar.mana_pc spellcrafter.tmp matches ..0005 run title @s actionbar ["",{score:{name:"$actionbar.mana",objective:"spellcrafter.tmp"},color:"aqua"}," ",{text:"",color:"aqua"},{text:"▌▌▌▌▌▌▌▌▌▌",color:"gray"}," ",{score:{name:"$actionbar.d0",objective:"spellcrafter.tmp"},color:"gray"},{text:".",color:"gray"},{score:{name:"$actionbar.d1",objective:"spellcrafter.tmp"},color:"gray"},{score:{name:"$actionbar.d2",objective:"spellcrafter.tmp"},color:"gray"}]
execute if score $actionbar.mana_pc spellcrafter.tmp matches 06..15 run title @s actionbar ["",{score:{name:"$actionbar.mana",objective:"spellcrafter.tmp"},color:"aqua"}," ",{text:"▌",color:"aqua"},{text:"▌▌▌▌▌▌▌▌▌",color:"gray"}," ",{score:{name:"$actionbar.d0",objective:"spellcrafter.tmp"},color:"gray"},{text:".",color:"gray"},{score:{name:"$actionbar.d1",objective:"spellcrafter.tmp"},color:"gray"},{score:{name:"$actionbar.d2",objective:"spellcrafter.tmp"},color:"gray"}]
execute if score $actionbar.mana_pc spellcrafter.tmp matches 16..25 run title @s actionbar ["",{score:{name:"$actionbar.mana",objective:"spellcrafter.tmp"},color:"aqua"}," ",{text:"▌▌",color:"aqua"},{text:"▌▌▌▌▌▌▌▌",color:"gray"}," ",{score:{name:"$actionbar.d0",objective:"spellcrafter.tmp"},color:"gray"},{text:".",color:"gray"},{score:{name:"$actionbar.d1",objective:"spellcrafter.tmp"},color:"gray"},{score:{name:"$actionbar.d2",objective:"spellcrafter.tmp"},color:"gray"}]
execute if score $actionbar.mana_pc spellcrafter.tmp matches 26..35 run title @s actionbar ["",{score:{name:"$actionbar.mana",objective:"spellcrafter.tmp"},color:"aqua"}," ",{text:"▌▌▌",color:"aqua"},{text:"▌▌▌▌▌▌▌",color:"gray"}," ",{score:{name:"$actionbar.d0",objective:"spellcrafter.tmp"},color:"gray"},{text:".",color:"gray"},{score:{name:"$actionbar.d1",objective:"spellcrafter.tmp"},color:"gray"},{score:{name:"$actionbar.d2",objective:"spellcrafter.tmp"},color:"gray"}]
execute if score $actionbar.mana_pc spellcrafter.tmp matches 36..45 run title @s actionbar ["",{score:{name:"$actionbar.mana",objective:"spellcrafter.tmp"},color:"aqua"}," ",{text:"▌▌▌▌",color:"aqua"},{text:"▌▌▌▌▌▌",color:"gray"}," ",{score:{name:"$actionbar.d0",objective:"spellcrafter.tmp"},color:"gray"},{text:".",color:"gray"},{score:{name:"$actionbar.d1",objective:"spellcrafter.tmp"},color:"gray"},{score:{name:"$actionbar.d2",objective:"spellcrafter.tmp"},color:"gray"}]
execute if score $actionbar.mana_pc spellcrafter.tmp matches 46..55 run title @s actionbar ["",{score:{name:"$actionbar.mana",objective:"spellcrafter.tmp"},color:"aqua"}," ",{text:"▌▌▌▌▌",color:"aqua"},{text:"▌▌▌▌▌",color:"gray"}," ",{score:{name:"$actionbar.d0",objective:"spellcrafter.tmp"},color:"gray"},{text:".",color:"gray"},{score:{name:"$actionbar.d1",objective:"spellcrafter.tmp"},color:"gray"},{score:{name:"$actionbar.d2",objective:"spellcrafter.tmp"},color:"gray"}]
execute if score $actionbar.mana_pc spellcrafter.tmp matches 56..65 run title @s actionbar ["",{score:{name:"$actionbar.mana",objective:"spellcrafter.tmp"},color:"aqua"}," ",{text:"▌▌▌▌▌▌",color:"aqua"},{text:"▌▌▌▌",color:"gray"}," ",{score:{name:"$actionbar.d0",objective:"spellcrafter.tmp"},color:"gray"},{text:".",color:"gray"},{score:{name:"$actionbar.d1",objective:"spellcrafter.tmp"},color:"gray"},{score:{name:"$actionbar.d2",objective:"spellcrafter.tmp"},color:"gray"}]
execute if score $actionbar.mana_pc spellcrafter.tmp matches 66..75 run title @s actionbar ["",{score:{name:"$actionbar.mana",objective:"spellcrafter.tmp"},color:"aqua"}," ",{text:"▌▌▌▌▌▌▌",color:"aqua"},{text:"▌▌▌",color:"gray"}," ",{score:{name:"$actionbar.d0",objective:"spellcrafter.tmp"},color:"gray"},{text:".",color:"gray"},{score:{name:"$actionbar.d1",objective:"spellcrafter.tmp"},color:"gray"},{score:{name:"$actionbar.d2",objective:"spellcrafter.tmp"},color:"gray"}]
execute if score $actionbar.mana_pc spellcrafter.tmp matches 76..85 run title @s actionbar ["",{score:{name:"$actionbar.mana",objective:"spellcrafter.tmp"},color:"aqua"}," ",{text:"▌▌▌▌▌▌▌▌",color:"aqua"},{text:"▌▌",color:"gray"}," ",{score:{name:"$actionbar.d0",objective:"spellcrafter.tmp"},color:"gray"},{text:".",color:"gray"},{score:{name:"$actionbar.d1",objective:"spellcrafter.tmp"},color:"gray"},{score:{name:"$actionbar.d2",objective:"spellcrafter.tmp"},color:"gray"}]
execute if score $actionbar.mana_pc spellcrafter.tmp matches 86..95 run title @s actionbar ["",{score:{name:"$actionbar.mana",objective:"spellcrafter.tmp"},color:"aqua"}," ",{text:"▌▌▌▌▌▌▌▌▌",color:"aqua"},{text:"▌",color:"gray"}," ",{score:{name:"$actionbar.d0",objective:"spellcrafter.tmp"},color:"gray"},{text:".",color:"gray"},{score:{name:"$actionbar.d1",objective:"spellcrafter.tmp"},color:"gray"},{score:{name:"$actionbar.d2",objective:"spellcrafter.tmp"},color:"gray"}]
execute if score $actionbar.mana_pc spellcrafter.tmp matches 0096.. run title @s actionbar ["",{score:{name:"$actionbar.mana",objective:"spellcrafter.tmp"},color:"aqua"}," ",{text:"▌▌▌▌▌▌▌▌▌▌",color:"aqua"},{text:"",color:"gray"}," ",{score:{name:"$actionbar.d0",objective:"spellcrafter.tmp"},color:"gray"},{text:".",color:"gray"},{score:{name:"$actionbar.d1",objective:"spellcrafter.tmp"},color:"gray"},{score:{name:"$actionbar.d2",objective:"spellcrafter.tmp"},color:"gray"}]

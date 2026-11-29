#> as caster, at @s

function spellcrafter:as_caster/use_fail
tellraw @s ["",{text:"> ",color:"red",bold:true},{text:"This wand is from an old version of SpellCrafter! You must use it on a Wand Editor table to update it.",color:"gray"}]

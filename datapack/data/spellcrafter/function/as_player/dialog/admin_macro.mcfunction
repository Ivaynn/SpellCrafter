
$dialog show @s { \
  "type": "minecraft:multi_action", "title": {"text": "SpellCrafter: Admin Menu","color": "#965ed6"}, \
  "columns": 2, "pause": true, "exit_action": {"label": {"translate": "gui.done"}}, \
  "actions": [ \
    { "label": {"text": "Infinite Mana: ",  "extra": ["$(t_m_lbl)"]}, "action": {"type": "minecraft:run_command", "command": "$(t_m_cmd)"}}, \
    { "label": {"text": "No Cooldown: ",    "extra": ["$(t_c_lbl)"]}, "action": {"type": "minecraft:run_command", "command": "$(t_c_cmd)"}}, \
    { "label": {"text": "Untargetable: ",   "extra": ["$(t_u_lbl)"]}, "action": {"type": "minecraft:run_command", "command": "$(t_u_cmd)"}}, \
    { "label": {"text": "Inventory Menu: ", "extra": ["$(t_i_lbl)"]}, "action": {"type": "minecraft:run_command", "command": "$(t_i_cmd)"}}, \
    { "label": "Clear Wand Cooldown", "action": {"type": "minecraft:run_command", "command": "function spellcrafter:as_player/clear_cooldown"}}, \
    { "label": "Clear All Projectiles", "action": {"type": "minecraft:run_command", "command": "function spellcrafter:as_projectile/clear/init"}}, \
    { "label": "Get Items...", "action": { \
      "type": "minecraft:show_dialog", "dialog": {"type": "minecraft:multi_action", "title": {"text": "SpellCrafter: Items", "color": "#965ed6"}, \
      "columns": 2, "pause": true, "exit_action": {"label": {"translate": "gui.done"}}, \
      "actions": [ \
        {"label": {"text": "Wand"},                "action": {"type": "minecraft:run_command", "command": "loot give @s loot spellcrafter:wand"}}, \
        {"label": {"text": "Mana Cookie"},         "action": {"type": "minecraft:run_command", "command": "loot give @s loot spellcrafter:cookie"}}, \
        {"label": {"text": "Wand Editor"},         "action": {"type": "minecraft:run_command", "command": "loot give @s loot spellcrafter:egg/table"}}, \
        {"label": {"text": "Target Dummy Egg"},    "action": {"type": "minecraft:run_command", "command": "loot give @s loot spellcrafter:egg/dummy"}}, \
        {"label": {"text": "Mystic Merchant Egg"}, "action": {"type": "minecraft:run_command", "command": "loot give @s loot spellcrafter:egg/trader"}}, \
        {"label": {"text": "Import Book"},         "action": {"type": "minecraft:run_command", "command": "loot give @s loot spellcrafter:code_book"}}]}}}, \
    { "label": "Datapack Options...", "action": {"type": "minecraft:run_command", "command": "function spellcrafter:options/show"}}, \
]}

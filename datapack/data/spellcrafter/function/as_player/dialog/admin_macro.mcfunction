
$dialog show @s { \
  type: "minecraft:multi_action", title: {text: "SpellCrafter: Admin Menu", color: "#965ed6"}, \
  columns: 2, pause: true, exit_action: {label: {translate: "gui.done"}}, \
  actions: [ \
    { label: {text: "Infinite Mana: ", extra: [$(t_m_lbl)]}, action: {type: "minecraft:run_command", command: "$(t_m_cmd)"}}, \
    { label: {text: "Ignore Cooldown: ", extra: [$(t_c_lbl)]}, action: {type: "minecraft:run_command", command: "$(t_c_cmd)"}}, \
    { label: {text: "Untargetable: ", extra: [$(t_u_lbl)]}, action: {type: "minecraft:run_command", command: "$(t_u_cmd)"}}, \
    { label: {text: "Inventory Menu: ", extra: [$(t_i_lbl)]}, action: {type: "minecraft:run_command", command: "$(t_i_cmd)"}}, \
    { label: "Clear Wand Cooldown", action: {type: "minecraft:run_command", command: "function spellcrafter:as_player/clear_cooldown"}}, \
    { label: "Clear All Projectiles", action: {type: "minecraft:run_command", command: "function spellcrafter:as_projectile/clear/init"}}, \
    { label: "Get Items...", action: { \
      type: "minecraft:show_dialog", dialog: {type: "minecraft:multi_action", title: {text: "SpellCrafter: Items", color: "#965ed6"}, \
      columns: 2, pause: true, exit_action: {label: {translate: "gui.done"}}, \
      actions: [ \
        {label: ["",{translate: "spellcrafter.wand.name", fallback: "Wand"}, " ", {atlas: "minecraft:items", sprite:"minecraft:item/stick", shadow_color:[0,0,0,0]}], action: {type: "minecraft:run_command", command: "loot give @s loot spellcrafter:wand"}}, \
        {label: ["",{translate: "spellcrafter.item.cookie.name", fallback: "Mana Cookie"}, " ", {atlas: "minecraft:items", sprite:"minecraft:item/cookie", shadow_color:[0,0,0,0]}], action: {type: "minecraft:run_command", command: "loot give @s loot spellcrafter:cookie"}}, \
        {label: ["",{translate: "spellcrafter.table.name", fallback: "Wand Editor"}, " ", {atlas: "minecraft:items", sprite:"minecraft:item/endermite_spawn_egg", shadow_color:[0,0,0,0]}], action: {type: "minecraft:run_command", command: "loot give @s loot spellcrafter:egg/table"}}, \
        {label: ["",{translate: "spellcrafter.entity.target_dummy", fallback: "Target Dummy"}, " ", {atlas: "minecraft:items", sprite:"minecraft:item/allay_spawn_egg", shadow_color:[0,0,0,0]}], action: {type: "minecraft:run_command", command: "loot give @s loot spellcrafter:egg/dummy"}}, \
        {label: ["",{translate: "spellcrafter.entity.trader", fallback: "Mystic Merchant"}, " ", {atlas: "minecraft:items", sprite:"minecraft:item/wandering_trader_spawn_egg", shadow_color:[0,0,0,0]}], action: {type: "minecraft:run_command", command: "loot give @s loot spellcrafter:egg/trader"}}, \
        {label: ["",{translate: "spellcrafter.item.code_book.name", fallback: "Import Wand"}, " ", {atlas: "minecraft:items", sprite:"minecraft:item/writable_book", shadow_color:[0,0,0,0]}], action: {type: "minecraft:run_command", command: "loot give @s loot spellcrafter:code_book"}}, \
      ]}}}, \
    { label: "Datapack Options...", action: { \
      type: "minecraft:show_dialog", dialog: {type: "minecraft:confirmation", title: {text: "SpellCrafter: Options", color: "#965ed6"}, \
      columns: 1, pause: true, \
      body: {type: "minecraft:plain_message", width: 300, contents: ["", {text: "[?] Hover for details", color: "gray", hover_event: {action: "show_text", value: ["", \
        {translate: "spellcrafter.admin.options.damage_caster.name",      fallback: "Damage Caster", color: "gray"}, {text: " • ", color: "#965ed6"}, {translate: "spellcrafter.admin.options.damage_caster.description", fallback: "Toggle if spells should damage their caster"}, "\n\n", \
        {translate: "spellcrafter.admin.options.dummy_text.name",         fallback: "Target Dummy Text", color: "gray"}, {text: " • ", color: "#965ed6"}, {translate: "spellcrafter.admin.options.dummy_text.description", fallback: "Type of target dummy damage indicator"}, "\n\n", \
        {translate: "spellcrafter.admin.options.warnings.name",           fallback: "Show Warnings", color: "gray"}, {text: " • ", color: "#965ed6"}, {translate: "spellcrafter.admin.options.warnings.description", fallback: "Toggle performance warnings in chat"}, "\n\n", \
        {translate: "spellcrafter.admin.options.shared_cooldowns.name",   fallback: "Shared Cooldowns", color: "gray"}, {text: " • ", color: "#965ed6"}, {translate: "spellcrafter.admin.options.shared_cooldowns.description", fallback: "Toggle if the cooldown from using a wand should apply to other wands"}, "\n\n", \
        {translate: "spellcrafter.admin.options.destructive_spells.name", fallback: "Destructive Spells", color: "gray"}, {text: " • ", color: "#965ed6"}, {translate: "spellcrafter.admin.options.destructive_spells.description", fallback: "Toggle if spells should be able to break and place blocks"}, "\n\n", \
        {translate: "spellcrafter.admin.options.trader_spawn.name",       fallback: "Trader Spawning", color: "gray"}, {text: " • ", color: "#965ed6"}, {translate: "spellcrafter.admin.options.trader_spawn.description", fallback: "Spawn frequency of Mystic Merchants"}, "\n\n", \
        {translate: "spellcrafter.admin.options.caster_convert.name",     fallback: "Caster Converting", color: "gray"}, {text: " • ", color: "#965ed6"}, {translate: "spellcrafter.admin.options.caster_convert.description", fallback: "How often vanilla mobs become spellcasters"}, "\n\n", \
        {translate: "spellcrafter.admin.options.projectile_cap.name",     fallback: "Projectile Cap", color: "gray"}, {text: " • ", color: "#965ed6"}, {translate: "spellcrafter.admin.options.projectile_cap.description", fallback: "Maximum number of projectiles moving at the same time"}, "\n\n", \
        {translate: "spellcrafter.admin.options.min_cooldown.name",       fallback: "Wand Cooldown", color: "gray"}, {text: " • ", color: "#965ed6"}, {translate: "spellcrafter.admin.options.min_cooldown.description", fallback: "Minimum wand cooldown in ticks (20 ticks = 1 second)"}, "\n\n", \
        {translate: "spellcrafter.admin.options.max_summons.name",        fallback: "Max Summons", color: "gray"}, {text: " • ", color: "#965ed6"}, {translate: "spellcrafter.admin.options.max_summons.description", fallback: "Maximum number of summoned entities by player"}, \
      ]}}]}, \
      inputs: [ \
        {key: "k_dc", label: {translate: "spellcrafter.admin.options.damage_caster.name",      fallback: "Damage Caster"},      type: "minecraft:single_option", options: $(o_dc)}, \
        {key: "k_dt", label: {translate: "spellcrafter.admin.options.dummy_text.name",         fallback: "Target Dummy Text"},  type: "minecraft:single_option", options: $(o_dt)}, \
        {key: "k_sw", label: {translate: "spellcrafter.admin.options.warnings.name",           fallback: "Show Warnings"},      type: "minecraft:single_option", options: $(o_sw)}, \
        {key: "k_sc", label: {translate: "spellcrafter.admin.options.shared_cooldowns.name",   fallback: "Shared Cooldowns"},   type: "minecraft:single_option", options: $(o_sc)}, \
        {key: "k_ds", label: {translate: "spellcrafter.admin.options.destructive_spells.name", fallback: "Destructive Spells"}, type: "minecraft:single_option", options: $(o_ds)}, \
        {key: "k_ts", label: {translate: "spellcrafter.admin.options.trader_spawn.name",       fallback: "Trader Spawning"},    type: "minecraft:single_option", options: $(o_ts)}, \
        {key: "k_cc", label: {translate: "spellcrafter.admin.options.caster_convert.name",     fallback: "Caster Converting"},  type: "minecraft:single_option", options: $(o_cc)}, \
        {key: "k_pc", label: {translate: "spellcrafter.admin.options.projectile_cap.name",     fallback: "Projectile Cap"},     type: "minecraft:number_range", start: 0, end: 5000, step: 10, initial: $(o_pc)}, \
        {key: "k_mc", label: {translate: "spellcrafter.admin.options.min_cooldown.name",       fallback: "Wand Cooldown"},      type: "minecraft:number_range", start: 1, end: 200, step: 1, initial: $(o_mc)}, \
        {key: "k_ms", label: {translate: "spellcrafter.admin.options.max_summons.name",        fallback: "Max Summons"},        type: "minecraft:number_range", start: 0, end: 100, step: 1, initial: $(o_ms)}, \
      ], \
      yes: {label: {translate: "gui.done"}, action: {type: "minecraft:dynamic/run_command", template: "$(save_cmd)"}}, \
      no: {label: {translate: "gui.cancel"}}, \
    }}} \
]}

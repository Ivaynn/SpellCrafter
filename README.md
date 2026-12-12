# SpellCrafter

SpellCrafter is a Minecraft data pack that adds over 100 unique spells you can combine in endless ways! Inspired by _Noita_, this system lets you craft your own magic, discover rare spells, and create powerful combinations.

<br>

> **Note** \
> This project is currently in its alpha stage - you may encounter bugs and unbalanced features. You can contribute here (by creating an issue or pull request) or join the Discord server.

<br>

<p align="center">
  <img src="./docs/img/banner.png" width="80%">
</p>


<h3 align="center">
  <a href="https://discord.gg/QAtc7ZgPxS">Discord</a> | 
  <a href="https://www.planetminecraft.com/data-pack/spellcrafter/">PlanetMinecraft</a> |
  <a href="https://modrinth.com/project/spellcrafter">Modrinth</a> |
  <a href="https://www.youtube.com/watch?v=tMNynL_ZzsY">YouTube</a>
</h3>

Using the resource pack isn't required, but it's highly recommended. You can find it in the [Releases Page](https://github.com/Ivaynn/SpellCrafter/releases) or in the Modrinth and PlanetMinecraft links above.


<br>

## Installation

- Download the [Latest Release](https://github.com/Ivaynn/SpellCrafter/releases/latest)

- Install the data pack in your world

- Install the resource pack (optional, but highly recommended)

- Use `/trigger SpellCrafter` to check your installation





<br>

## Getting Started



### 1. Find or spawn a Mystic Merchant

These traders can spawn naturally, or you can spawn one:

```
/loot give @s loot spellcrafter:egg/trader
```



### 2. Buy a wand and some spells

Each trader offers a unique, randomly generated selection of spells and wands.
![Trader](./docs/img/trader.png)



### 3. Craft and place a Wand Editor

| Wand Editor Recipe | Items |
| -- | -- |
| ![Recipe](./docs/img/recipe_table.png) | 4 Obsidian <br/> 2 Amethyst Shards <br/> 1 Book

```
/loot give @s loot spellcrafter:egg/table
```



### 4. Open the editor while holding your wand

Here, you can edit the spells of your wand. Put spells in this menu to add them to your wand.

![Wand Editor](./docs/img/wand_editor.png)



### 5. Save and shoot your wand

Exit the Wand Editor to save the spells to your wand. You can check the item's description to see the spell list, mana cost, cooldown and available slots.

![Wand Description](./docs/img/wand_description.png)





<br>

## Spells


**→** | Projectile
\
Spells that shoot a projectile. They usually travel in a straight line and deal damage when they hit something, but this can be modified by other spells. The spell list continues where the projectile ends.


**⛶** | Modifier
\
Spells that modify a projectile. These can be stacked and completely change how the projectile behaves. They can change its damage, range, speed, trajectory, appearance, ...


**✦** | Instant
\
Spells that get cast instantly and cannot be modified. These can summon entities, protect you, create explosions, teleport entities, create shields, affect nearby projectiles, ...


**⚝** | Special
\
Spells that affect the wand in unique ways and don't fit any of the other categories. These can modify the wand properties, change spell order, copy other spells, ...


A complete list of spells is available at https://ivaynn.github.io/SpellCrafter.




<br>

## Advancements

You can use advancements to track your progress! Find new spells to expand your collection:

![Advancements](./docs/img/advancements.png)





<br>

## Target Dummy

Target dummies can be used to test your wands. They display the damage taken and they can even use a wand if you give them one. To remove the dummy, give it an egg or another target dummy's spawn egg.

![Target Dummy](./docs/img/target_dummy.png)


| Target Dummy Recipe | Items |
| -- | -- |
| ![Recipe](./docs/img/recipe_dummy.png) | 8 Diamonds <br/> 1 Egg

```
/loot give @s loot spellcrafter:egg/dummy
```





<br>

## Mystic Merchant

This wandering trader spawns wearing a magical hat. Their random spawns are linked to players, so you're more likely to see them on servers with other people.

They sell a random selection of spells and a few wands that already have some spells in them. They can also sell their hat and mana cookies, used to permanently increase the player's mana.

Mystic Merchants can be spawned with their egg (only obtainable with commands):

```
/loot give @s loot spellcrafter:egg/trader
```





<br>

## Enemies

Most human-shaped mobs can also be spawned holding a randomly generated wand.

```
/loot give @s loot spellcrafter:egg/mob/husk
/loot give @s loot spellcrafter:egg/mob/zombie_villager
/loot give @s loot spellcrafter:egg/mob/stray
/loot give @s loot spellcrafter:egg/mob/vindicator
/loot give @s loot spellcrafter:egg/mob/wither_skeleton
```

These enemies always drop their wand when killed. Each mob type has a fixed "Tier" which controls their mana and how strong their spells and wands can be.





<br>

## Admin Tools

### Datapack Options
An interactive options menu, used to toggle certain features.
```
/function spellcrafter:admin/options
```



### Infinite Mana
Disable mana restrictions when casting a spell (toggle).
```
/function spellcrafter:admin/infinite_mana
```



### No Cooldown
Disable cooldown restrictions when casting a spell (toggle).
```
/function spellcrafter:admin/no_cooldown
```



### Clear Cooldowns
Clear wand item cooldowns for all wands in your inventory.
```
/function spellcrafter:admin/clear_cooldowns
```



### Untargetable
Become untargetable by spells (toggle).
```
/function spellcrafter:admin/untargetable
```



### Spells Menu
Replaces your inventory with a menu containing all spells and a wand builder (toggle).

```
/function spellcrafter:admin/spells_menu
```
Disables the collection advancements while enabled.





<br>

## Compatibility Notes

- Made for Minecraft Java Edition 26.4
- Each SpellCrafter version is made for a specific Minecraft version
- Everything uses the `spellcrafter` namespace/prefix
- This project follows [Smithed](https://docs.smithed.dev/) conventions
- Block lists are generated using data from [PrismarineJS](https://github.com/PrismarineJS/minecraft-data)





<br>

## Contribute

Found a bug? Have a suggestion? Join the [Discord](https://discord.gg/QAtc7ZgPxS), create an [issue](https://github.com/Ivaynn/SpellCrafter/issues) or a [pull request](https://github.com/Ivaynn/SpellCrafter/pulls).

Want to help with translations? [en_us.json](resources/assets/spellcrafter/lang/en_us.json) contains all the translation strings, use it as a template. Translations are made by contributors and may not be fully accurate or up to date.

When contributing with assets (textures or models), only submit work that you made yourself or that you have the rights to share. By contributing, you agree that they can be used, modified and redistributed under this project's [MIT license](./LICENSE).



### Special Thanks

- **Menaicimus** and **LaBaguettee** for testing and feedback during the early prototyping stage
- Players at [legitimoose.com](https://legitimoose.com) for playtesting, feedback and suggestions
- [dobrosabokja](https://github.com/DobroSaBokja) for feedback and direct contributions on GitHub
- [Reblok](https://www.planetminecraft.com/member/reblok/) for the new wand textures ([a5e3c3b](https://github.com/Ivaynn/SpellCrafter/commit/a5e3c3ba6414c5a3651c5668ac4647ba22e1f795))
- **narcikitty** for the `pt_br` translations
- **sus_dev** for the `pl_pl` translations


<br>

> [!NOTE]
> Not affiliated with `legitimoose.com` - only using this server to host an arena game with SpellCrafter. To play, join and use `/world 453ef6d7-fb32-4bf4-bc27-e2fd7e238d23`




<br>

## License
MIT license, check [LICENSE](./LICENSE) for more details.

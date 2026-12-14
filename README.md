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
  <a href="https://discord.gg/QAtc7ZgPxS">Discord</a> •
  <a href="https://www.planetminecraft.com/data-pack/spellcrafter/">PlanetMinecraft</a> •
  <a href="https://modrinth.com/project/spellcrafter">Modrinth</a> •
  <a href="https://smithed.net/packs/spellcrafter">Smithed</a> •
  <a href="https://www.youtube.com/watch?v=tMNynL_ZzsY">YouTube</a>
</h3>

Using the resource pack isn't required, but it's highly recommended. You can find it in the [Releases Page](https://github.com/Ivaynn/SpellCrafter/releases) or in the project pages in the links above.


<br>

## Installation

- Download the [Latest Release](https://github.com/Ivaynn/SpellCrafter/releases/latest)

- Install the data pack in your world

- Install the resource pack (optional, but highly recommended)

- Use `/trigger SpellCrafter` to check your installation





<br>

## Getting Started



### 1. Find or buy wands and spells

There are two ways of obtaining wands and spells:

- You can buy them from Mystic Merchants, which spawn with a unique selection of spells and wands

- Certain mobs can spawn holding a wand with spells. They can use it to attack you and drop it when they die



### 2. Craft and place a Wand Editor

| Wand Editor Recipe | Items |
| -- | -- |
| ![Recipe](./docs/img/recipe_table.png) | 4 Obsidian <br/> 2 Amethyst Shards <br/> 1 Book



### 3. Open the editor while holding your wand

Here, you can edit the spells of your wand. Put spells in this menu to add them to your wand.

![Wand Editor](./docs/img/wand_editor.png)



### 4. Save and shoot your wand

Exit the Wand Editor to save the spells to your wand. You can check the item's description to see the spell list, mana cost, cooldown and available slots.

![Wand Description](./docs/img/wand_description.png)





<br>

## Spells

Check the full list of spells in the [Project Page](https://ivaynn.github.io/SpellCrafter/)


**→** Projectile
\
Spells that shoot a projectile. They usually travel in a straight line and deal damage when they hit something, but this can be modified by other spells. The spell list continues where the projectile ends.


**⛶** Modifier
\
Spells that modify a projectile. These can be stacked and completely change how the projectile behaves. They can change its damage, range, speed, trajectory, appearance, ...


**✦** Instant
\
Spells that get cast instantly and cannot be modified. These can summon entities, protect you, create explosions, teleport entities, create shields, affect nearby projectiles, ...


**⚝** Special
\
Spells that affect the wand in unique ways and don't fit any of the other categories. These can modify the wand properties, change spell order, copy other spells, ...





<br>

## Advancements

There are two advancement pages. The first is for progression, similar to vanilla Minecraft advancements, and the second tracks which spells you have found:

![Advancements](./docs/img/advancements.png)





<br>

## Mana Cookies

When you start making more complicated wands, you'll quickly run out of mana. To fix this, you'll need some cookies! You can buy them from a Mystic Merchant or craft them with the recipe below:


| Mana Cookie Recipe | Items |
| -- | -- |
| ![Recipe](./docs/img/recipe_cookie.png) | 2 Wheat <br/> 1 Cocoa Beans <br/> 1 Diamond <br/> 1 XP Bottle





<br>

## Target Dummy

Target dummies can be used to test your wands. They display the damage taken and they can even use a wand if you give them one. To remove the dummy, give it an egg or another target dummy's spawn egg.

![Target Dummy](./docs/img/target_dummy.png)


| Target Dummy Recipe | Items |
| -- | -- |
| ![Recipe](./docs/img/recipe_dummy.png) | 8 Diamonds <br/> 1 Egg





<br>

## Mystic Merchant

This wandering trader spawns wearing a magical hat. Their random spawns are linked to players, so you're more likely to see them on servers with other people.

They sell a random selection of spells and a few wands that already have some spells in them. They can also sell their hat and mana cookies, used to permanently increase the player's mana.

![Trader](./docs/img/trader.png)





<br>

## Admin Tools

Use `/function <name>` to run these:

| Name | Description |
| --- | --- |
| `spellcrafter:admin/options` | An interactive options menu, used to toggle certain features |
| `spellcrafter:admin/infinite_mana` | Disable mana restrictions when casting a spell (toggle) |
| `spellcrafter:admin/no_cooldown` | Disable cooldown restrictions when casting a spell (toggle) |
| `spellcrafter:admin/clear_cooldowns` | Clear wand item cooldowns for all wands in your inventory |
| `spellcrafter:admin/untargetable` | Become untargetable by spells (toggle) |
| `spellcrafter:admin/spells_menu` | Replaces your inventory with a custom menu (toggle) |



### Custom Items

Use `/loot give @s loot <name>` to get these:

| Name | Description |
| --- | --- |
| `spellcrafter:wand` | The Base Wand |
| `spellcrafter:spells/...` | Any Spell |
| `spellcrafter:cookie` | Mana Cookie |
| `spellcrafter:hats/...` | Wizard Hats |
| `spellcrafter:egg/dummy` | Target Dummy (Spawn Egg) |
| `spellcrafter:egg/trader` | Mystic Merchant (Spawn Egg) |
| `spellcrafter:egg/table` | Wand Editor (Spawn Egg) |
| `spellcrafter:code_book` | Import Wand Book: see below |



### Importing wands with their code
1. `/loot give @s loot spellcrafter:code_book`
2. Paste your wand code in the first page of the book
3. Open a **Wand Editor** table while holding it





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

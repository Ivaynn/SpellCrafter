
**SpellCrafter** is a Minecraft data pack that adds over 100 unique spells you can combine in endless ways! Inspired by _Noita_, this system lets you craft your own magic, discover rare spells, and create powerful combinations.

Using the resource pack isn't required, but it's highly recommended.


> **Note** \
> This project is currently in its alpha stage - you may encounter bugs and unbalanced features. You can contribute on [GitHub](https://github.com/Ivaynn/SpellCrafter) or join the [Discord server](https://discord.gg/QAtc7ZgPxS).

![Banner](https://raw.githubusercontent.com/Ivaynn/SpellCrafter/refs/heads/main/docs/img/banner.png)


Here's a [short video](https://youtu.be/tMNynL_ZzsY) showcasing this data pack.


<br>

## Getting Started



### 1. Find or buy wands and spells

There are two ways of obtaining wands and spells:

- You can buy them from Mystic Merchants, which spawn with a unique selection of spells and wands

- Certain mobs can spawn holding a wand with spells. They can use it to attack you and drop it when they die



### 2. Craft and place a Wand Editor

| Wand Editor Recipe | Items |
| -- | -- |
| ![Recipe](https://raw.githubusercontent.com/Ivaynn/SpellCrafter/refs/heads/main/docs/img/recipe_table.png) | 4 Obsidian <br/> 2 Amethyst Shards <br/> 1 Book



### 3. Open the editor while holding your wand

Here, you can edit the spells of your wand. Put spells in this menu to add them to your wand.


![Wand Editor](https://raw.githubusercontent.com/Ivaynn/SpellCrafter/refs/heads/main/docs/img/wand_editor.png)




### 4. Save and shoot your wand

Exit the Wand Editor to save the spells to your wand. You can check the item's description to see the spell list, mana cost, cooldown and available slots.

![Wand Description](https://raw.githubusercontent.com/Ivaynn/SpellCrafter/refs/heads/main/docs/img/wand_description.png)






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

![Advancements](https://raw.githubusercontent.com/Ivaynn/SpellCrafter/refs/heads/main/docs/img/advancements.png)





<br>

## Mana Cookies

When you start making more complicated wands, you'll quickly run out of mana. To fix this, you'll need some cookies! You can buy them from a Mystic Merchant or craft them with the recipe below:


| Mana Cookie Recipe | Items |
| -- | -- |
| ![Recipe](https://raw.githubusercontent.com/Ivaynn/SpellCrafter/refs/heads/main/docs/img/recipe_cookie.png) | 2 Wheat <br/> 1 Cocoa Beans <br/> 1 Diamond <br/> 1 XP Bottle





<br>

## Target Dummy

Target dummies can be used to test your wands. They display the damage taken and they can even use a wand if you give them one. To remove the dummy, give it an egg or another target dummy's spawn egg.


![Target Dummy](https://raw.githubusercontent.com/Ivaynn/SpellCrafter/refs/heads/main/docs/img/target_dummy.png)


| Target Dummy Recipe | Items |
| -- | -- |
| ![Recipe](https://raw.githubusercontent.com/Ivaynn/SpellCrafter/refs/heads/main/docs/img/recipe_dummy.png) | 8 Diamonds <br/> 1 Egg





<br>

## Mystic Merchant

This wandering trader spawns wearing a magical hat. Their random spawns are linked to players, so you're more likely to see them on servers with other people.

They sell a random selection of spells and a few wands that already have some spells in them. They can also sell their hat and mana cookies, used to permanently increase the player's mana.

![Trader](https://raw.githubusercontent.com/Ivaynn/SpellCrafter/refs/heads/main/docs/img/trader.png)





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

## Contributing

Found a bug? Have a suggestion? Join the [Discord](https://discord.gg/QAtc7ZgPxS) or create an [Issue](https://github.com/Ivaynn/SpellCrafter/issues)!

from pathlib import Path
import re
import json

version = 2

datapack_root = Path(__file__).resolve().parent.parent / 'datapack'


def sub_once(pattern: str, repl: str, text: str, where: Path) -> str:
    text, count = re.subn(pattern, repl, text)
    if count != 1:
        raise ValueError(f'{where}: expected exactly 1 match for {pattern!r}, found {count}')
    return text


path = datapack_root / 'data/spellcrafter/function/load.mcfunction'
text = path.read_text(encoding='utf-8')
text = sub_once(r'(scoreboard players set #version spellcrafter\.options) \d+', rf'\g<1> {version}', text, path)
path.write_text(text, encoding='utf-8', newline='\n')

path = datapack_root / 'data/spellcrafter/loot_table/wand.json'
loot_table = json.loads(path.read_text(encoding='utf-8'))
modifier = next(m for m in loot_table['modifier'] if isinstance(m, dict) and m.get('type') == 'minecraft:set_custom_data')
modifier['tag'] = sub_once(r'(version:)\s*\d+', rf'\g<1>{version}', modifier['tag'], path)
path.write_text(json.dumps(loot_table, indent=4, ensure_ascii=False), encoding='utf-8', newline='\n')

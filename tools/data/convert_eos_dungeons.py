#!/usr/bin/env python3
"""Stage 2: the Explorers of Sky dungeons for game/data/dungeons.json.

Dungeons: every Explorers of Sky dungeon gets vanilla Explorers of Sky's floors, spawn lists, item lists and trap lists
(the vanilla ROM's mappa_s.bin / arm9 dungeon table, read with tools/eos/convert_dungeons.py, music ids from its
overlay 10 table). The Red dungeons and the item/trap tables
they use are kept; the EoS tables are rebuilt. gen_extra_spread.py then adds the Pokemon these lists don't have.
  - a dungeon that is already in dungeons.json keeps its "index" and "level_reset";
  - otherwise it is numbered after the Red ones in vanilla order, with level_reset from its restriction flags (bit 4).
  The conversion is also written to WORK_DIR/tmp/eos/eos_dungeons_full.json.
Abilities are no longer set here: the game takes every species' abilities from scripts/core/own_abilities.gd.
Needs items.json after gen_eos_items.py (exclusive items appear in the item lists).
"""
import json
import os
import re
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, '..', 'eos'))
import convert_dungeons as CD  # noqa: E402
from paths import EOS, T_EOS, common, rd  # noqa: E402

def save_ascii(path, obj):
    """Compact JSON with non-ASCII escaped (the format the game's species/dungeons files have always had)."""
    with open(common.p(path), 'w', encoding='utf-8') as f:
        json.dump(obj, f, separators=(',', ':'))


CATNAME_RX = {**CD.CATNAME, 15: 'exclusive'}


def eos_dungeons(db, items, species):
    """The Explorers of Sky dungeons from the vanilla ROM: floors, spawn, item and trap lists."""
    S = common.load_json(os.path.join(T_EOS, 'strings_e.json'))
    base = dict(CD.red_part(db), dungeons=db['dungeons'])     # numbering continues after every current dungeon
    return CD.from_rom(EOS, S, base, items, species, CATNAME_RX, ov10_base=EOS)


def merge_dungeons(db, R):
    arm9 = rd(EOS, 'arm9.bin')
    old = db['dungeons']
    red = CD.red_part(db)
    out = dict(red['dungeons'])
    top = max(int(v.get('index', 0)) for v in red['dungeons'].values())
    vk = list(R['dungeons'])                      # vanilla order (R is the vanilla conversion now)
    vindex = {k: top + 1 + i for i, k in enumerate(vk)}
    top = max([top] + [int(v['index']) for k, v in old.items() if k.startswith('eos_')] + list(vindex.values()))
    for k, d in R['dungeons'].items():
        d = dict(d)
        flags = struct.unpack_from('<I', arm9, 0xA0C64 + 12 * d['eos_id'])[0]
        if k in old:
            d['index'] = old[k]['index']
            if 'level_reset' in old[k]:
                d['level_reset'] = old[k]['level_reset']
        elif k in vindex:
            d['index'] = vindex[k]
            d['level_reset'] = bool(flags & 16)
        else:
            d['index'] = top + 1 + d['eos_id']
        out[k] = d
    return {'dungeons': out, 'item_tables': R['item_tables'], 'trap_tables': R['trap_tables']}


def main():
    G = common.DATA
    db = common.load_json(f'{G}/dungeons.json')
    items = common.load_json(f'{G}/items.json')
    species = common.load_json(f'{G}/species.json')
    R = eos_dungeons(db, items, species)
    with open(common.p(os.path.join(T_EOS, 'eos_dungeons_full.json')), 'w') as f:
        json.dump(R, f)
    new = merge_dungeons(db, R)
    save_ascii(f'{G}/dungeons.json', new)
    print('convert_eos_dungeons: %d EoS dungeons (vanilla Explorers of Sky lists), %d item tables, %d trap tables'
          % (len(R['dungeons']), len(new['item_tables']), len(new['trap_tables'])))


if __name__ == '__main__':
    main()

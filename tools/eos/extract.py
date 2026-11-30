#!/usr/bin/env python3
"""Explorers of Sky intermediate files (into WORK_DIR/tmp/eos).

From the extracted vanilla ROM (common.EOS):
  eos/strings_e.json          every string of MESSAGE/text_e.str (cp1252; undefined bytes -> U+FFFD)
  eos/items_all.json          all 1400 items: item_p.bin + names (string 6773+id) + descriptions (6773+3931+id)
The dungeon, fixed-room, tileset and move-animation intermediates are made by convert_dungeons.py,
fixed_rooms.py, tilesets.py and tools/fx/.
"""
import codecs
import json
import os
import re
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from paths import EOS, T_EOS, rd, common  # noqa: E402

ITEM_NAME = 6773
ITEM_DESC = 6773 + 3931
N_ITEMS = 1400


def _latin1_fallback(e):
    return ''.join(chr(b) for b in e.object[e.start:e.end]), e.end


codecs.register_error('eos_latin1', _latin1_fallback)


def decode_str(data, errors='replace'):
    """MESSAGE/text_e.str: a table of u32 offsets (the first one also gives the count), NUL-terminated cp1252."""
    n = struct.unpack_from('<I', data, 0)[0] // 4
    out = []
    for o in struct.unpack_from('<%dI' % n, data, 0):
        e = data.find(b'\0', o)
        if e < 0:
            e = len(data)
        out.append(data[o:e].decode('cp1252', errors=errors))
    return out


def strings(base, errors='replace'):
    return decode_str(rd(base, 'fs', 'MESSAGE', 'text_e.str'), errors)


def clean(s):
    """Plain text of an in-game string: control tags [..] removed, whitespace collapsed."""
    return ' '.join(re.sub(r'\[[^\]]*\]', '', s).split())


def items_all(S, item_p):
    out = []
    for k in range(N_ITEMS):
        e = item_p[(k + 1) * 16:(k + 2) * 16]
        buy, sell, cat, spr, iid, move, rmin, rmax, pal, act, flags = struct.unpack_from('<HHBBHHBBBBB', e, 0)
        out.append({'id': k, 'name': clean(S[ITEM_NAME + k]), 'desc': clean(S[ITEM_DESC + k]), 'cat': cat, 'buy': buy, 'sell': sell,
                    'sprite': spr, 'pal': pal, 'move': move, 'rmin': rmin, 'rmax': rmax, 'act': act, 'flags': flags})
    return out


def dump(path, obj, **kw):
    with open(common.p(path), 'w', encoding='utf-8') as f:
        json.dump(obj, f, **kw)


def main():
    # vanilla strings
    V = strings(EOS, 'replace')
    dump(os.path.join(T_EOS, 'strings_e.json'), V)
    dump(os.path.join(T_EOS, 'items_all.json'), items_all(V, rd(EOS, 'fs', 'BALANCE', 'item_p.bin')), ensure_ascii=False)
    print('extract: %d vanilla strings, %d items' % (len(V), N_ITEMS))

if __name__ == '__main__':
    main()

#!/usr/bin/env python3
"""Regional forms (Alolan, Galarian, Hisuian, Paldean): the 54 that SpriteCollab has a sprite for.

Red and Explorers of Sky have no regional forms, so this step is the remake's own addition. It works on the
finished game/data tables in place (and can be run again: it removes what it added before):
  species.json   the forms (tools/data/proto.py build_regional: PokeAPI types, base stats, abilities, moves)
  growth.json    their Red-style level-up numbers (proto.py build_pmd, the same mapping as other later Pokemon)
  moves.json     the few moves only these forms learn (the prototype's main-series descriptors, like gen_data.py)
  evo.json       regional lines evolve into their own forms; evolutions only a regional form has in the main series
                 (Perrserker, Sirfetch'd, Cursola, Obstagoon, Runerigus, Overqwil, Sneasler, Clodsire) move to it
  friend_areas   each form lives in the Friend Area whose residents' types fit it best
  dungeons.json  where each form spawns (SPAWNS below: a dungeon that fits its type, near its normal form's level)
Run after tools/eos/build.py (it needs the final dungeons.json) and before tools/sprites/build.py.
Skipped in Red-only builds (Red's content only)."""
import json
import os
import re
import sys
from collections import Counter

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path[:0] = [os.path.dirname(HERE), HERE]
import common  # noqa: E402
import proto  # noqa: E402
import proto_tables as T  # noqa: E402

D = common.DATA
SUFFIXES = tuple(T.REGIONAL_PREFIX)
MARK = 2                        # 4th element of a dungeon spawn entry: placed by this step
RARE_SHARE = 0.02               # the Galarian birds: rare, like the legendaries gen_extra_spread places

# key: (dungeon, first floor, last floor, level, rare)
SPAWNS = {
    '0019Al': ('murky_cave', 1, 6, 5, 0), '0020Al': ('murky_cave', 10, 19, 25, 0),
    '0026Al': ('lightning_field', 26, 29, 25, 0), '0027Al': ('frosty_forest', 4, 9, 15, 0),
    '0028Al': ('mt_freeze', 8, 15, 22, 0), '0037Al': ('frosty_forest', 1, 5, 12, 0),
    '0038Al': ('frosty_grotto', 1, 5, 33, 0), '0050Al': ('mt_steel', 1, 8, 5, 0),
    '0051Al': ('eos_boulder_quarry', 1, 5, 20, 0), '0052Al': ('eos_the_nightmare', 1, 11, 5, 0),
    '0053Al': ('eos_the_nightmare', 5, 17, 47, 0), '0074Al': ('thunderwave_cave', 2, 5, 4, 0),
    '0075Al': ('lightning_field', 10, 20, 22, 0), '0076Al': ('lightning_field', 20, 30, 35, 0),
    '0088Al': ('eos_murky_forest', 1, 7, 10, 0), '0089Al': ('eos_dark_wasteland', 1, 16, 32, 0),
    '0103Al': ('eos_southern_jungle', 1, 10, 28, 0), '0105Al': ('darknight_relic', 8, 15, 28, 0),
    '0052Ga': ('mt_steel', 1, 9, 5, 0), '0077Ga': ('uproar_forest', 1, 10, 14, 0),
    '0078Ga': ('solar_cave', 11, 20, 30, 0), '0079Ga': ('eos_lake_afar', 1, 20, 12, 0),
    '0080Ga': ('eos_lake_afar', 15, 25, 30, 0), '0199Ga': ('eos_lake_afar', 21, 25, 36, 0),
    '0083Ga': ('eos_rock_path', 1, 5, 13, 0), '0110Ga': ('oddity_cave', 8, 15, 20, 0),
    '0122Ga': ('mt_freeze', 1, 15, 18, 0), '0144Ga': ('solar_cave', 20, 20, 35, 1),
    '0145Ga': ('northern_range', 20, 25, 40, 1), '0146Ga': ('murky_cave', 15, 19, 36, 1),
    '0222Ga': ('stormy_sea', 10, 30, 25, 0), '0263Ga': ('howling_forest', 1, 8, 8, 0),
    '0264Ga': ('howling_forest', 9, 15, 20, 0), '0554Ga': ('frosty_forest', 1, 6, 12, 0),
    '0555Ga': ('eos_icicle_forest', 1, 10, 35, 0), '0562Ga': ('buried_relic', 10, 30, 25, 0),
    '0058Hi': ('mt_blaze', 1, 12, 12, 0), '0059Hi': ('magma_cavern', 10, 23, 30, 0),
    '0100Hi': ('eos_far_amp_plains', 1, 9, 18, 0), '0101Hi': ('eos_amp_plains', 1, 10, 25, 0),
    '0157Hi': ('eos_deep_dark_crater', 6, 14, 53, 0), '0211Hi': ('grand_sea', 1, 9, 30, 0),
    '0215Hi': ('northern_range', 1, 15, 25, 0), '0503Hi': ('eos_brine_cave', 1, 9, 36, 0),
    '0549Hi': ('eos_treeshroud_forest', 1, 20, 35, 0), '0570Hi': ('sinister_woods', 5, 13, 12, 0),
    '0571Hi': ('eos_deep_dusk_forest', 1, 12, 32, 0), '0628Hi': ('sky_tower', 15, 25, 28, 0),
    '0705Hi': ('wyvern_hill', 10, 20, 30, 0), '0706Hi': ('wyvern_hill', 21, 30, 40, 0),
    '0713Hi': ('eos_vast_ice_mountain', 1, 9, 42, 0), '0724Hi': ('eos_mystery_jungle', 15, 29, 40, 0),
    '0128Pa': ('great_canyon', 8, 12, 15, 0), '0194Pa': ('eos_drenched_bluff', 1, 6, 4, 0),
}

# [from, into, level, how] (evo.json: level 0 = item / special; 'f' = friendship at that level). The normal line's
# rule, or the main series' (PokeAPI) where it differs and the game has the item (Ice Stone).
EVOS = [
    ('0019Al', '0020Al', 20), ('0027Al', '0028Al', 0, 'icestone'), ('0037Al', '0038Al', 0, 'icestone'),
    ('0050Al', '0051Al', 26), ('0052Al', '0053Al', proto.FRIEND_LV, 'f'), ('0074Al', '0075Al', 25),
    ('0075Al', '0076Al', 0, 'linkingcord'), ('0088Al', '0089Al', 38),
    ('0052Ga', '0863', 28), ('0077Ga', '0078Ga', 40), ('0079Ga', '0080Ga', 37), ('0079Ga', '0199Ga', 0, 'kingsrock'),
    ('0083Ga', '0865', 0), ('0222Ga', '0864', 38), ('0263Ga', '0264Ga', 20), ('0264Ga', '0862', 0),
    ('0554Ga', '0555Ga', 0, 'icestone'), ('0562Ga', '0867', 0),
    ('0058Hi', '0059Hi', 0, 'firestone'), ('0100Hi', '0101Hi', 0, 'leafstone'), ('0211Hi', '0904', 0),
    ('0215Hi', '0903', 0, 'razorclaw'), ('0570Hi', '0571Hi', 30), ('0705Hi', '0706Hi', 50),
    ('0194Pa', '0980', 20),
]
# evolutions the main series gives only the regional form: taken away from the normal one
REGION_ONLY = {'0863', '0865', '0864', '0862', '0867', '0904', '0903', '0980'}


def norm(s):
    return re.sub(r'[^a-z0-9]', '', s.lower())


def is_regional(k):
    return len(k) > 4 and k[4:] in SUFFIXES


def load(name):
    return common.load_json(os.path.join(D, name))


def save(name, obj):
    with open(common.p(os.path.join(D, name)), 'w', encoding='utf-8') as f:
        json.dump(obj, f, separators=(',', ':'))


def move_entry(k, v):
    """A main-series move in the game's moves.json format (gen_data.py, the moves after Red)."""
    import gen_data
    o = {'id': -1, 'name': k, 't': v['t'], 'p': v.get('p', 0), 'pp': v['pp'], 'a1': v['a'], 'a2': v['a2'], 'crit': v.get('critP', 12),
         'hits': v.get('hits', 1) if isinstance(v.get('hits', 1), int) else 1, 'ai': 10,
         'r': {'room': 'room', 'line': 'line', 'corner': 'front_corners'}.get(v.get('r', ''), 'front'), 'c': v['c'], 'post_red': 1,
         'regional': 1}
    for key in gen_data.EFFECT_KEYS_NEW:
        if key in v:
            o[key] = v[key]
    return o


def main():
    if common.RED_ONLY:
        print('regional forms: skipped (Red only)')
        return
    P = proto.build_all()
    R = P['REGIONAL']
    species, growth, evo, moves = load('species.json'), load('growth.json'), load('evo.json'), load('moves.json')
    fa, dungeons = load('friend_areas.json'), load('dungeons.json')

    # ---- moves: the game's spelling where it has the move (SolarBeam ...), else a new entry
    by_norm = {norm(k): k for k in moves}
    added_moves = []
    for k in [k for k in moves if moves[k].get('regional')]:
        del moves[k]
    by_norm = {norm(k): k for k in moves}

    def move_name(n):
        if n in moves:
            return n
        if norm(n) in by_norm:
            return by_norm[norm(n)]
        v = P['MOVES'].get(n)
        if not v:
            return None
        moves[n] = move_entry(n, v)
        by_norm[norm(n)] = n
        added_moves.append(n)
        return n

    # ---- species + growth
    for k in [k for k in species if is_regional(k)]:
        del species[k]
    mon = growth['mon']
    for k in [k for k in mon if is_regional(k)]:
        del mon[k]
    for key, d in R.items():
        base = key[:4]
        if base not in species:
            continue
        learn, seen = [], set()
        for lv, n in d['learn']:
            m = move_name(n)
            if m and m not in seen:
                seen.add(m)
                learn.append([lv, m])
        s = {'name': d['name'], 'types': d['types'], 'ab': d.get('ab_ms') or d['ab'] or species[base].get('ab', []), 'learn': learn, 'tm': [], 'exp': d['xp'] // 4,
             'recruit': 0 if d.get('lg') else 50, 'size': 1, 'shadow': 1, 'regen': 100, 'asleep': 8, 'speed': 1,
             'move': True, 'b': d['b'], 'red': 0, 'form': key[4:], 'base': base}
        if d.get('hab_ms'):
            s['hab'] = d['hab_ms']
        if d.get('pre'):
            s['pre'] = d['pre']
        if d.get('lg'):
            s['legend'] = 1
        if 'rsize' in species[base]:
            s['rsize'] = species[base]['rsize']
        species[key] = s
        rec = list(P['PMD']['mon'][key])
        xp_table = P['PMD']['xp'][rec[6]]
        if xp_table in growth['xp']:
            rec[6] = growth['xp'].index(xp_table)
        else:
            growth['xp'].append(xp_table)
            rec[6] = len(growth['xp']) - 1
        mon[key] = rec

    # ---- evolutions
    for k in [k for k in evo if is_regional(k)]:
        del evo[k]
    for frm, v in list(evo.items()):
        evo[frm] = [t for t in v if t[0] not in REGION_ONLY and not is_regional(t[0])]
        if not evo[frm]:
            del evo[frm]
    for e in EVOS:
        frm, to = e[0], e[1]
        if frm in species and to in species:
            evo.setdefault(frm, []).append(list(e[1:]))

    # ---- Friend Areas: the area whose residents' types fit best (main type counts double); ties: the emptier one
    smap, areas = fa['species'], fa['areas']
    for k in [k for k in smap if is_regional(k)]:
        del smap[k]
    for a in areas.values():
        a['species'] = [k for k in a['species'] if not is_regional(k)]
    small = {k for k, a in areas.items() if int(a.get('cap', 99)) <= 3}       # the legendaries' own small areas
    aff = {k: Counter() for k in areas}
    fill = Counter()
    for sp, a in smap.items():
        if a not in aff or sp not in species:
            continue
        fill[a] += 1
        t = species[sp]['types']
        aff[a][t[0]] += 2
        for x in t[1:]:
            aff[a][x] += 1
    for key in R:
        if key not in species:
            continue
        if species[key].get('legend'):
            area = smap.get(key[:4])                    # the Galarian birds: their normal form's own area
        else:
            t = species[key]['types']

            def score(a):
                tot = sum(aff[a].values()) or 1
                return (2 * aff[a][t[0]] + sum(aff[a][x] for x in t[1:])) / tot
            cands = [a for a in areas if a not in small]
            area = max(cands, key=lambda a: (round(score(a), 3), -fill[a] / max(1, int(areas[a].get('cap', 1)))))
        if area:
            smap[key] = area
            areas[area]['species'].append(key)
            fill[area] += 1

    # ---- spawns
    DG = dungeons['dungeons']
    for d in DG.values():
        for f in d.get('floors', []):
            f['pk'] = [e for e in f['pk'] if not is_regional(str(e[0]))]
    import gen_extra_spread
    placed = 0
    for key, (dk, f0, f1, lv, rare) in SPAWNS.items():
        if key not in species or dk not in DG:
            continue
        if not gen_extra_spread.recruitable(dk, DG[dk]):
            print(f'  warning: {key} placed in {dk}, where it can\'t be recruited')
        fl = DG[dk]['floors']
        for i in range(max(1, f0) - 1, min(f1, len(fl))):
            pk = fl[i]['pk']
            if not pk:
                continue                                # floors with no wild Pokemon (boss / fixed floors)
            tot = sum(int(e[2]) for e in pk)
            w = max(1, int(tot * RARE_SHARE)) if rare else max(1, tot // len(pk))
            pk.append([key, lv, w, MARK])
            placed += 1

    save('species.json', species)
    save('growth.json', growth)
    save('evo.json', evo)
    save('moves.json', moves)
    save('friend_areas.json', fa)
    save('dungeons.json', dungeons)
    print(f'regional forms: {sum(1 for k in species if is_regional(k))} species, {placed} floor spawns, '
          f'new moves {added_moves}')


if __name__ == '__main__':
    main()

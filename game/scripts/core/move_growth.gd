class_name MoveGrowth
extends RefCounted
## Rescue Team DX's move growth, as a remake option (the launcher's Game page -> Move Growth).
##   - A move's Exp. belongs to the move, not to one Pokémon: every team member that knows it shares its grade
##     (Game.flags.move_exp = {move name: Exp.}), as in DX.
##   - Each use of a growing move gives it 1 Exp. (DX: the per-floor move Exp. value is 1 on every floor of every
##     dungeon). DX's boosts (its move-growth status, equip effect, Rare Quality, Makuhita Dojo tickets) aren't in.
##   - Which moves grow: DX's own list (see DX_GROWS / DX_NO_GROW).
##   - Grades: DX's growth table (pokemon/grade.bin, the table every DX move uses). Reaching a row's Exp. raises
##     the move one grade (24 grade-ups, Lv. 1-25) and adds that row's power / accuracy / PP; Exp. starts again
##     from 0. At the top grade Exp. stops.
##   - Only the team benefits; enemies never do.

const EXP_PER_USE := 1

## DX grade.bin, table 0: [Exp. to the next grade, power, accuracy, PP gained at that grade-up].
const DX_GRADE := [
	[15, 1, 0, 0], [25, 1, 1, 0], [40, 1, 0, 1], [70, 1, 0, 0], [90, 1, 1, 0], [110, 1, 0, 1],
	[150, 1, 0, 0], [200, 1, 1, 0], [230, 1, 0, 1], [260, 1, 0, 0], [300, 1, 1, 0], [400, 1, 0, 1],
	[500, 1, 0, 0], [750, 1, 1, 0], [1000, 1, 0, 1], [1500, 1, 0, 0], [2000, 1, 1, 0], [2500, 1, 0, 1],
	[3000, 1, 0, 0], [4000, 1, 1, 0], [5000, 1, 0, 1], [5000, 1, 0, 0], [5000, 1, 1, 0], [5000, 1, 0, 1],
]

static func enabled() -> bool:
	return not load("res://scripts/core/launcher_cfg.gd").red_part("growth")     # the launcher's Game page

## DX's own list (act_data_info.bin: a move grows when its growth byte is set). It matches "damaging moves grow,
## status moves don't" except for these. Moves DX doesn't have follow that rule.
const DX_GROWS := ["Vital Throw", "Rage", "Rock Smash", "Pursuit", "Bide", "Uproar", "Knock Off", "Doom Desire",
	"Wrap", "Future Sight", "Revenge"]
const DX_NO_GROW := ["Selfdestruct", "Explosion", "Seismic Toss", "Splash", "Struggle"]

static func grows(move_name: String) -> bool:
	if move_name == "" or move_name in DX_NO_GROW:
		return false
	if move_name in DX_GROWS:
		return true
	var M: Dictionary = DB.moves.get(move_name, {})
	return str(M.get("c", "X")) != "X" and int(M.get("p", 0)) > 0

static func exp_of(move_name: String) -> int:
	return int((Game.flags.get("move_exp", {}) as Dictionary).get(move_name, 0))

## {level (1..25), exp (in this grade), need (to the next, 0 at the top), power, pp, acc}
static func info(move_name: String) -> Dictionary:
	var out := {"level": 1, "exp": 0, "need": 0, "power": 0, "pp": 0, "acc": 0}
	if not grows(move_name):
		return out
	var left := exp_of(move_name)
	var g := 0
	while g < DX_GRADE.size() and left >= int(DX_GRADE[g][0]):
		left -= int(DX_GRADE[g][0])
		out.power += int(DX_GRADE[g][1])
		out.acc += int(DX_GRADE[g][2])
		out.pp += int(DX_GRADE[g][3])
		g += 1
	out.level = g + 1
	if g < DX_GRADE.size():
		out.need = int(DX_GRADE[g][0])
		out.exp = left
	return out

## The move as the team member uses it: power and accuracy with the move's growth.
static func apply(m: Mon, move_name: String, mv: Dictionary) -> Dictionary:
	if not enabled() or m == null or not m.is_team() or not grows(move_name):
		return mv
	var g := info(move_name)
	if int(g.power) == 0 and int(g.acc) == 0:
		return mv
	var out := mv.duplicate()
	out.p = int(mv.get("p", 0)) + int(g.power)
	for k in ["a1", "a2"]:
		if out.has(k) and int(out[k]) <= 100:                    # >100 = never misses
			out[k] = mini(100, int(out[k]) + int(g.acc))
	return out

## PP: a move slot carries its growth bonus in "mg_pp"; this brings max PP (and PP) in line with the move's
## current grade, or takes the bonus back off when Move growth is turned off.
static func sync_slot(slot: Dictionary) -> void:
	var mname := str(slot.get("name", ""))
	var want := int(info(mname).pp) if enabled() and grows(mname) else 0
	var have := int(slot.get("mg_pp", 0))
	if want == have:
		return
	var d := want - have
	slot["mg_pp"] = want
	slot.max_pp = maxi(1, int(slot.get("max_pp", 1)) + d)
	slot.pp = clampi(int(slot.get("pp", 0)) + maxi(d, 0), 0, int(slot.max_pp))

static func sync_moves(moves: Array) -> void:
	for s in moves:
		if s is Dictionary:
			sync_slot(s)

## Every team / Friend Area Pokémon (and the team on the floor) after a move grew or the option changed.
static func sync_all(dg = null) -> void:
	for e in Game.team + Game.friends:
		sync_moves(e.get("moves", []))
	if dg != null:
		for m in dg.team_mons:
			if m != null:
				sync_moves(m.moves)

## Adds Exp. to a move; returns the new level when it went up, else 0. DX: a grade-up starts the Exp. again
## from 0 (any extra is lost), one grade at a time; at the top grade Exp. stops.
static func add_exp(move_name: String, n: int) -> int:
	if not enabled() or not grows(move_name) or n <= 0:
		return 0
	var g := info(move_name)
	if int(g.need) <= 0:
		return 0
	var me: Dictionary = Game.flags.get("move_exp", {})
	me[move_name] = exp_of(move_name) + mini(n, int(g.need) - int(g.exp))
	Game.flags["move_exp"] = me
	var after := int(info(move_name).level)
	return after if after > int(g.level) else 0

class_name AbilityFx
extends RefCounted
## Red's abilities outside the damage formula (Combat has the damage ones: Levitate, Guts, Huge/Pure Power,
## Intimidate, Thick Fat, Wonder Guard, Flash Fire, Volt/Water Absorb, the pinch abilities, Battle/Shell
## Armor, Sand Veil, Hustle, Compoundeyes, Marvel Scale, Plus/Minus).
## Sources: dungeon_damage.c (contact abilities, Sturdy), dungeon_move_util.c (their effects, Serene Grace,
## Shield Dust), move_orb_effects_1/2.c (status immunities, Early Bird, Synchronize, Hyper Cutter, Keen Eye,
## Clear Body/White Smoke via dungeon_logic.c), dungeon_turn_effects.c (Shed Skin, Speed Boost),
## dungeon_logic.c (Swift Swim, Chlorophyll), dungeon_misc.c (weather abilities, Trace, Color Change, Truant,
## Forecast), dungeon_move.c (Pressure, Soundproof, Illuminate), explosion.c (Damp), blow_away.c and the
## warp / switcher / hurl / pounce code (Suction Cups), move_orb_actions_2.c (Rock Head).

const CONTACT_CHANCE := 12            # gStatic/PoisonPoint/EffectSpore/FlameBody/CuteCharm/Stench/ArenaTrap/ShadowTag/MagnetPull
const SHED_SKIN_CHANCE := 50          # gShedSkinActivateChance
const SPEED_BOOST_TURNS := 250        # gSpeedBoostActivationFrame
const STENCH_TURNS := 3               # gStenchTerrifiedTurnsNo
const SOUND_MOVES := ["Growl", "Roar", "Metal Sound", "Sing", "Grasswhistle", "Supersonic", "Perish Song",
	"Screech", "Hyper Voice", "Snore", "Heal Bell"]
const EXPLOSION_MOVES := ["Selfdestruct", "Explosion"]

static func has(m: Mon, a: String) -> bool:
	return m != null and AI.ability_is(m, a)

## A status this Pokémon's ability keeps away. Returns the message ("%s" = its name) or "".
static func blocks_status(t: Mon, key: String) -> String:
	match key:
		"sleep", "yawn", "nightmare", "napping":
			if has(t, "insomnia"):
				return "%s's Insomnia prevents sleep!"
			if has(t, "vital spirit"):
				return "%s's Vital Spirit prevents sleep!"
		"para":
			if has(t, "limber"):
				return "%s's Limber prevents paralysis!"
		"confused":
			if has(t, "own tempo"):
				return "%s's Own Tempo prevents confusion!"
		"infatuated":
			if has(t, "oblivious"):
				return "%s's Oblivious prevents infatuation!"
		"poison", "badpoison":
			if has(t, "immunity"):
				return "%s's Immunity prevents poisoning!"
		"frozen":
			if has(t, "magma armor"):
				return "%s's Magma Armor prevents freezing!"
		"burn":
			if has(t, "water veil"):
				return "%s's Water Veil prevents burns!"
		"cringe":
			if has(t, "inner focus"):
				return "%s's Inner Focus prevents cringing!"
	return ""

## A stat drop the ability stops (Flower Veil is checked by the caller with the floor). Returns the message or "".
static func blocks_stat_drop(t: Mon, k: String) -> String:
	if has(t, "clear body") or has(t, "white smoke") or has(t, "full metal body"):
		return "%s's stats can't be lowered!"
	if k == "atk" and has(t, "hyper cutter"):
		return "%s's Hyper Cutter prevents its Attack from dropping!"
	if k == "acc" and has(t, "keen eye"):
		return "%s's Keen Eye prevents its accuracy from dropping!"
	if k == "def" and has(t, "big pecks"):                      # Gates to Infinity
		return "%s's Big Pecks prevents its Defense from dropping!"
	return ""

## Early Bird: sleep lasts half as long (at least 1 turn).
static func sleep_turns(t: Mon, turns: int) -> int:
	if has(t, "early bird") and turns < 0x7F:
		return maxi(1, turns / 2)
	return turns

## Serene Grace doubles a secondary effect's chance; Shield Dust on the target blocks it.
static func secondary_chance(m: Mon, ch: float) -> float:
	return minf(1.0, ch * 2.0) if has(m, "serene grace") else ch

static func blocks_secondary(m: Mon, t: Mon) -> bool:
	return t != m and has(t, "shield dust")

## Rock Head: no recoil.
static func no_recoil(m: Mon) -> bool:
	return has(m, "rock head")

## Soundproof against a sound move.
static func soundproof(t: Mon, move_name: String) -> bool:
	return move_name in SOUND_MOVES and has(t, "soundproof")

## Damp anywhere on the floor stops Selfdestruct / Explosion (and explosion traps).
static func damp_on_floor(fs: FloorState) -> bool:
	for m in fs.mons:
		if m.hp > 0 and has(m, "damp"):
			return true
	return false

## Suction Cups: can't be blown away, warped, switched or hurled.
static func anchored(t: Mon) -> bool:
	return has(t, "suction cups")

## Sturdy blocks one-hit KO damage (9999 / One-Shot Orb).
static func sturdy(t: Mon, dmg: int) -> bool:
	return dmg >= 9999 and has(t, "sturdy")

## Pressure: a move that reaches a foe with Pressure costs 1 more PP.
static func pressure_extra(m: Mon, targets: Array, fs: FloorState) -> int:
	for t in targets:
		if t != m and t.hp > 0 and fs.is_foe(m, t) and has(t, "pressure"):
			return 2 if EosItems.has(t, "pressure_boost") else 1
	return 0

## After m's attack dealt dmg to t (dungeon_damage.c, attacker next to target): Rough Skin, Mini Counter
## (Rebound Orb), Arena Trap / Shadow Tag / Magnet Pull, Static, Poison Point, Effect Spore, Flame Body,
## Cute Charm, Stench (12% each), then Trace and Color Change on the target.
static func after_damaged(d, m: Mon, t: Mon, dmg: int, physical: bool, move_type: String) -> void:
	var fs: FloorState = d.fs
	if m == null or t == null or m == t or m.hp <= 0:
		return
	if t.hp <= 0:
		return              # HandleDealingDamage_Async: a knocked-out target strikes back with nothing (no Rough Skin)
	if dmg > 0 and t.hp > 0 and has(t, "berserk") and t.hp * 2 < t.max_hp and (t.hp + dmg) * 2 >= t.max_hp:
		t.stages.spa = mini(20, int(t.stages.get("spa", 10)) + 1)
		d._msg("%s's Berserk raised its Sp. Atk!" % d._nm(t))
	if dmg > 0 and physical and t.hp > 0 and has(t, "weak armor"):
		t.stages["def"] = maxi(0, int(t.stages.get("def", 10)) - 1)
		t.status.fast = TurnRules.red_turns("fast", fs.rng, t, 8)
		d._msg("%s's Weak Armor lowered its Defense and sped it up!" % d._nm(t))
	if dmg > 0 and t.hp > 0 and bool(t.get_meta("gulp", false)) and fs.is_foe(m, t):
		t.remove_meta("gulp")                      # Gulp Missile: spits its catch at the attacker
		d._msg("%s spat out its catch!" % d._nm(t))
		d._hurt(m, maxi(1, m.max_hp / 4), t, true)
		m.stages["def"] = maxi(0, int(m.stages.get("def", 10)) - 1)
		if m.hp <= 0:
			await d.faint(m, t)
			return
	if dmg > 0 and t.hp > 0 and has(t, "seed sower") and terrain(fs) != "grassy":
		set_terrain(d, "grassy")
	if dmg > 0 and physical and has(t, "toxic debris") and not fs.traps.has(t.pos):
		fs.traps[t.pos] = {"id": "poison", "seen": true}
		d._msg("Poison spikes were scattered around %s!" % d._nm(t))
	if dmg > 0 and t.hp > 0 and has(t, "stamina"):
		t.stages["def"] = mini(20, int(t.stages.get("def", 10)) + 1)
		d._msg("%s's Stamina raised its Defense!" % d._nm(t))
	if dmg > 0 and t.hp > 0 and has(t, "rattled") and move_type in ["Bug", "Ghost", "Dark"]:
		rattled(d, t)
	if dmg > 0 and physical and has(m, "rattled") and has(t, "intimidate"):
		rattled(d, m)                           # Red's Intimidate weakens its physical hit: that rattles it too
	var adjacent := FloorState.cheb(m.pos, t.pos) <= 1 and not has(m, "long reach")   # Long Reach: never touches
	if adjacent and dmg > 0:
		var ret := 0
		if int(t.status.get("rebound", 0)) > 0 and physical:
			ret += 1
		if has(t, "rough skin") or has(t, "iron barbs"):   # Iron Barbs: SMD, like Rough Skin
			ret += 2
		if ret > 0:
			var back := maxi(1, dmg * ret / 4)
			d._msg("%s was hurt by the counterattack!" % d._nm(m))
			d._hurt(m, back, t, true)
			d._msg("%s took %d damage!" % [d._nm(m), back])
			if m.hp <= 0:
				await d.faint(m, t)
				return
		pickpocket(d, m, t)
		mummy(d, m, t)
		perish_body(d, m, t)
		wandering_spirit(d, m, t)
		if has(t, "gooey") and m.hp > 0:
			m.status.slow = TurnRules.red_turns("slow", fs.rng, m, 8)
			d._msg("%s's Gooey slowed %s down!" % [d._nm(t), d._nm(m)])
		var roll := func() -> bool: return fs.rng.randi_range(0, 99) < CONTACT_CHANCE
		if has(t, "arena trap") and not AI.is_type(m, "Flying") and not has(m, "levitate") and roll.call():
			_status(d, m, "shadow_hold", 10, "Arena Trap prevents movement!")
		if has(t, "shadow tag") and roll.call():
			_status(d, m, "shadow_hold", 10, "Shadow Tag prevents movement!")
		if has(t, "magnet pull") and AI.is_type(m, "Steel") and roll.call():
			_status(d, m, "shadow_hold", 10, "Magnet Pull prevents movement!")
		if has(t, "static") and physical and roll.call():
			_status(d, m, "para", 20, "Static caused paralysis!")
		if has(t, "poison point") and roll.call():
			_status(d, m, "poison", 20, "Poison Point struck!")
		if has(t, "effect spore") and physical and roll.call():
			match fs.rng.randi_range(0, 2):
				0: _status(d, m, "poison", 20, "Effect Spore scattered spores!")
				1: _status(d, m, "para", 20, "Effect Spore scattered spores!")
				2: _status(d, m, "sleep", sleep_turns(m, fs.rng.randi_range(3, 6)), "Effect Spore scattered spores!")
		if has(t, "flame body") and roll.call():
			_status(d, m, "burn", 20, "Flame Body caused a burn!")
		if has(t, "cute charm") and physical and roll.call():
			_status(d, m, "infatuated", 10, "Cute Charm caused infatuation!")
		if has(t, "stench") and roll.call():
			m.status.terrified = STENCH_TURNS
			d._msg("A horrid stench billowed out!")
	if t.hp > 0:
		if has(t, "trace") and str(t.ability).to_lower().replace("-", " ") == "trace":
			var pool: Array = [m.ability]
			var a2 = m.get("ability2")
			if a2 != null and str(a2) != "":
				pool.append(str(a2))
			pool = pool.filter(func(x): return str(x) != "" and str(x).to_lower() != "trace")
			if not pool.is_empty():
				t.ability = str(pool[fs.rng.randi() % pool.size()])
				d._msg("%s traced %s's %s!" % [d._nm(t), d._nm(m), t.ability.capitalize().replace("-", " ")])
		if has(t, "color change") and dmg > 0 and move_type != "" and move_type != "None" and not (move_type in t.types):
			t.types = [move_type]
			d._msg("%s's Color Change made it the %s type!" % [d._nm(t), move_type])
		if has(t, "illuminate"):
			d.spawn_timer = 9999                   # wildMonSpawnFrames = 999: a wild Pokémon appears soon

static func _status(d, m: Mon, key: String, turns: int, text: String) -> void:
	var why := blocks_status(m, key)
	if why == "":
		why = HeldItems.blocks_status(m, key)
	if why != "" or m.has_status(key):
		return
	d._msg(text)
	m.status[key] = TurnRules.red_turns(key, d.fs.rng, m, turns)
	if key == "sleep" and m.visual:
		m.visual.play("Idle")

## Synchronize (move_orb_effects_1.c): when t is burned / poisoned / paralyzed, Pokémon next to it that
## treat it as an enemy get the same status.
static func synchronize(d, t: Mon, key: String, turns: int) -> void:
	if not key in ["burn", "poison", "badpoison", "para"] or not has(t, "synchronize"):
		return
	var fs: FloorState = d.fs
	for k in 8:
		var o := fs.mon_at(t.pos + DB.DIRS[k])
		if o and o != t and o.hp > 0 and fs.is_foe(t, o) and not o.has_status(key) \
				and blocks_status(o, key) == "" and HeldItems.blocks_status(o, key) == "":
			o.status[key] = turns
			d._msg("%s's Synchronize shared the status with %s!" % [d._nm(t), d._nm(o)])

## Start of a floor and end of every turn: weather from abilities (Drizzle / Sand Stream / Drought; Air Lock
## and Cloud Nine nullify it), Forecast, Swift Swim / Chlorophyll speed, Shed Skin, Speed Boost.
static func end_of_turn(d) -> void:
	var fs: FloorState = d.fs
	update_weather(d)
	await end_of_turn_gen4(d)
	for m in fs.mons.duplicate():
		if m.hp <= 0:
			continue
		if has(m, "shed skin") and fs.rng.randi_range(0, 99) < SHED_SKIN_CHANCE:
			var any := false
			for k in ["poison", "badpoison", "burn", "para", "sleep", "confused", "frozen"]:
				if int(m.status.get(k, 0)) > 0:
					m.status[k] = 0
					any = true
			if any and (m.is_team() or fs.can_see(fs.leader, m.pos)):
				d._msg("%s's Shed Skin cured its status!" % d._nm(m))
		if has(m, "speed boost"):
			var n := int(m.get_meta("speed_boost_turns", 0)) + 1
			if n >= SPEED_BOOST_TURNS:
				n = 0
				m.status.fast = 0x7F
				if m.is_team() or fs.can_see(fs.leader, m.pos):
					d._msg("%s's Speed Boost raised its speed!" % d._nm(m))
			m.set_meta("speed_boost_turns", n)

static func update_weather(d) -> void:
	var fs: FloorState = d.fs
	if not fs.has_meta("weather_turns"):         # a weather move's weather wins while it lasts
		if not fs.has_meta("natural_weather"):
			fs.set_meta("natural_weather", fs.weather)
		var w := str(fs.get_meta("natural_weather"))
		for m in fs.mons:
			if m.hp <= 0:
				continue
			if has(m, "snow warning"):
				w = "hail"
			elif has(m, "drizzle"):
				w = "rain"
			elif has(m, "sand stream"):
				w = "sandstorm"
			elif has(m, "drought") or has(m, "orichalcum pulse"):
				w = "sunny"
		for m in fs.mons:                         # Primal weather beats the others
			if m.hp > 0 and has(m, "primordial sea"):
				w = "rain"
			elif m.hp > 0 and has(m, "desolate land"):
				w = "sunny"
		for m in fs.mons:
			if m.hp > 0 and (has(m, "air lock") or has(m, "cloud nine") or has(m, "delta stream")):
				w = "clear"
		fs.weather = w
	for m in fs.mons:
		var fast := 0
		if (has(m, "swift swim") and fs.weather == "rain") or (has(m, "chlorophyll") and fs.weather == "sunny"):
			fast = 1
		m.set_meta("weather_speed", fast)
		if has(m, "forecast"):
			var ty: String = {"sunny": "Fire", "rain": "Water", "hail": "Ice"}.get(fs.weather, "Normal")
			if m.types != [ty]:
				m.types = [ty]

# ======================================================================== Explorers of Sky and later abilities
## The added Pokémon carry vanilla Explorers of Sky's abilities or their main-series ones (scripts/core/own_abilities.gd).
## EoS's Gen 4 abilities follow its own rules (pret/pmd-sky); later ones the later Mystery Dungeon games' or the
## main series'. A few with no dungeon meaning (Honey Gather, Run Away-like ones) only have their name.

const PUNCH_MOVES := ["Comet Punch", "Mega Punch", "Fire Punch", "Ice Punch", "Thunderpunch", "Dizzy Punch",
	"Mach Punch", "Dynamicpunch", "Focus Punch", "Meteor Mash", "Shadow Punch", "Sky Uppercut", "Hammer Arm",
	"Bullet Punch", "Drain Punch", "Power-Up Punch"]
const BITE_MOVES := ["Bite", "Crunch", "Fire Fang", "Ice Fang", "Thunder Fang", "Poison Fang", "Hyper Fang",
	"Super Fang", "Psychic Fangs", "Jaw Lock"]
const PULSE_MOVES := ["Water Pulse", "Dark Pulse", "Dragon Pulse", "Aura Sphere", "Heal Pulse", "Origin Pulse"]
const POWDER_MOVES := ["Sleep Powder", "Stun Spore", "Poisonpowder", "Spore", "Powder", "Rage Powder", "Cotton Spore"]
const TYPE_SKINS := {"pixilate": "Fairy", "refrigerate": "Ice", "aerilate": "Flying", "galvanize": "Electric", "dragonize": "Dragon"}

## The type a move really has for this user (Normalize, the -ate abilities, Liquid Voice) and the
## power factor that goes with it. Returns [type, factor].
static func move_type(m: Mon, move_name: String, t: String) -> Array:
	if has(m, "normalize") and move_name != "":
		return ["Normal", 1.0]
	for a in TYPE_SKINS:
		if t == "Normal" and move_name != "" and has(m, a):
			return [TYPE_SKINS[a], 1.2]
	if move_name == "Aura Wheel" and has(m, "hunger switch") and bool(m.get_meta("hangry", false)):
		return ["Dark", 1.0]
	if move_name in SOUND_MOVES and has(m, "liquid voice"):
		return ["Water", 1.0]
	return [t, 1.0]

## Protean: the user turns into its move's type before using it.
static func protean(d, m: Mon, t: String) -> void:
	if (has(m, "protean") or has(m, "libero")) and t != "" and t != "None" and m.types != [t]:
		m.types = [t]
		d._msg("%s's %s made it become the %s type!" % [d._nm(m), "Protean" if has(m, "protean") else "Libero", t])

## Multi-hit moves (hits 0 in moves.json): 2 to 5 hits; Skill Link always 5.
static func multi_hits(m: Mon, rng: RandomNumberGenerator) -> int:
	if has(m, "skill link"):
		return 5
	return [2, 2, 3, 3, 4, 5][rng.randi() % 6]

## Damage changes after the formula. Returns the new damage.
static func modify_damage(d, att: Mon, def: Mon, mv: Dictionary, move_name: String, t: String, dmg: int, res: Dictionary, skin: float) -> int:
	if dmg <= 0:
		return dmg
	var f := skin
	var fs: FloorState = d.fs
	var p := int(mv.get("p", 0))
	var physical := bool(res.get("physical", true))
	if friend_guard(fs, def):
		f *= 0.75                               # Friend Guard on a teammate next to it
	if has(def, "fluffy"):
		if FloorState.cheb(att.pos, def.pos) <= 1 and not has(att, "long reach"):
			f *= 0.5                            # Fluffy: attackers next to it
		if t == "Fire":
			f *= 2.0
	if has(att, "steelworker") and t == "Steel":
		f *= 1.5
	if has(def, "grass pelt") and physical and terrain(fs) == "grassy":
		f /= 1.5                                # Grass Pelt: Defense x1.5 on Grassy Terrain
	if t == "Ghost" and has(def, "purifying salt"):
		f *= 0.5
	if move_name in SLICING_MOVES and has(att, "sharpness"):
		f *= 1.5
	if has(att, "supreme overlord"):
		f *= 1.0 + 0.1 * mini(5, overlord_count(d, att))
	if not physical:
		if ruin_near(fs, att, "vessel of ruin"):
			f *= 0.75                           # Vessel of Ruin: everyone else's special moves
		if ruin_near(fs, def, "beads of ruin"):
			f *= 4.0 / 3.0                      # Beads of Ruin: special moves hit everyone else harder
	if has(att, "quark drive") and terrain(fs) == "electric":
		f *= 1.3
	if has(att, "orichalcum pulse") and physical and fs.weather == "sunny":
		f *= 4.0 / 3.0
	var sound := move_name in SOUND_MOVES or move_name in LATER_SOUND_MOVES
	if sound and has(att, "punk rock"):
		f *= 1.3
	if sound and has(def, "punk rock"):
		f *= 0.5
	if t == "Steel" and ally_near(fs, att, "steely spirit", true):
		f *= 1.5
	if not physical and has(def, "ice scales"):
		f *= 0.5
	if ally_near(fs, att, "power spot", false):
		f *= 1.3
	if t == "Electric" and has(att, "transistor"):
		f *= 1.3
	if t == "Dragon" and has(att, "dragons maw"):
		f *= 1.5
	if has(def, "prism armor") and Combat.type_multiplier(t, def.types) > 1.0:
		f *= 0.75
	if has(att, "stakeout") and int(def.get_meta("arrived_turn", -99)) >= fs.turn - 1:
		f *= 2.0                                # Stakeout: a foe that just arrived
	if has(def, "shadow shield") and def.hp >= def.max_hp:
		f *= 0.5
	f *= terrain_factor(fs, att, def, t)
	if has(att, "analytic") and int(att.get_meta("last_hit_by", -1)) == def.uid:
		f *= 1.3                                # Analytic: the foe that last hit it
	if has(att, "defeatist") and att.hp * 2 <= att.max_hp:
		f *= 0.5                                # Defeatist (GtI / SMD; main-series half)
	var eff := int(res.get("eff", 2))
	if has(att, "technician") and p > 0 and p <= 6:   # main-series (power 60 or less)
		f *= 1.5
	if has(att, "iron fist") and move_name in PUNCH_MOVES:
		f *= 1.2
	if has(att, "adaptability") and t in att.types:
		f *= 4.0 / 3.0                          # STAB x2 instead of x1.5
	if has(att, "reckless") and mv.has("recoil"):
		f *= 1.2
	if has(att, "tinted lens") and eff == 1:
		f *= 2.0                                # main-series
	if (has(def, "solid rock") or has(def, "filter")) and eff == 3:
		f *= 0.75
	if has(att, "sniper") and bool(res.get("crit", false)):
		f *= 1.5
	if has(att, "protosynthesis") and fs.weather == "sunny":
		f *= 1.3
	if has(def, "heatproof") and t == "Fire":
		f *= 0.5
	if has(def, "dry skin") and t == "Fire":
		f *= 1.25                               # main-series
	if has(att, "sheer force") and mv.has("eff"):
		f *= 1.3
	if has(att, "infiltrator") and ((physical and int(def.status.get("reflect", 0)) > 0) or (not physical and int(def.status.get("light_screen", 0)) > 0)):
		f *= 2.0                                # undo the halving
	if t == "Electric" and int(att.get_meta("electromorph", 0)) > 0:
		f *= 2.0
		att.set_meta("electromorph", 0)
	if has(att, "rivalry"):
		f *= 1.0                                # no gender in dungeons here
	# Mega abilities
	if has(att, "tough claws") and physical:
		f *= 1.3
	if has(att, "strong jaw") and move_name in BITE_MOVES:
		f *= 1.5
	if has(att, "mega launcher") and move_name in PULSE_MOVES:
		f *= 1.5
	if has(att, "sand force") and fs.weather == "sandstorm" and t in ["Rock", "Ground", "Steel"]:
		f *= 1.3
	if t in ["Fairy", "Dark"]:
		f *= aura_factor(fs, "fairy aura" if t == "Fairy" else "dark aura")
	if has(def, "water bubble") and t == "Fire":
		f *= 0.5
	if has(att, "water bubble") and t == "Water":
		f *= 2.0
	if not physical and battery(fs, att):
		f *= 1.3
	if has(att, "parental bond") and int(att.get_meta("pb_hit", 0)) == 1:
		f *= 0.25                               # the second, weaker strike
	return maxi(1, int(round(dmg * f)))

## Moves that are absorbed instead of hurting (Motor Drive, Storm Drain, Sap Sipper, Dry Skin with Water).
## Returns true when absorbed (and applies the boost / heal).
static func absorbs(d, def: Mon, t: String, dmg: int, att: Mon = null, move_name := "") -> bool:
	var what := ""
	if t == "Fire" and has(def, "well baked body"):
		def.stages["def"] = mini(20, int(def.stages.get("def", 10)) + 2)
		d._msg("%s's Well-Baked Body took the heat and sharply raised its Defense!" % d._nm(def))
		return true
	if move_name in WIND_MOVES and has(def, "wind rider"):
		def.stages.atk = mini(20, int(def.stages.get("atk", 10)) + 1)
		d._msg("%s's Wind Rider rode the wind and raised its Attack!" % d._nm(def))
		return true
	var steady := att != null and (has(att, "propeller tail") or has(att, "stalwart"))   # can't be pulled in
	if t == "Electric" and has(def, "lightning rod") and not steady:
		def.stages.spa = mini(20, int(def.stages.get("spa", 10)) + 1)
		what = "%s's Lightning Rod absorbed it and raised its Sp. Atk!"
	elif t == "Electric" and has(def, "motor drive"):
		def.status.fast = 0x7F
		what = "%s's Motor Drive absorbed it and raised its speed!"
	elif t == "Water" and has(def, "storm drain") and not steady:
		def.stages.spa = mini(20, int(def.stages.get("spa", 10)) + 1)
		what = "%s's Storm Drain absorbed it and raised its Sp. Atk!"
	elif t == "Grass" and has(def, "sap sipper"):
		def.stages.atk = mini(20, int(def.stages.get("atk", 10)) + 1)
		what = "%s's Sap Sipper absorbed it and raised its Attack!"
	elif t == "Water" and has(def, "dry skin"):
		d.heal_hp(def, maxi(1, def.max_hp / 4))  # main-series
		what = "%s's Dry Skin absorbed it and restored HP!"
	if what == "":
		return false
	d._msg(what % d._nm(def))
	return true

static func crit_bonus(att: Mon) -> int:
	return 12 if has(att, "super luck") else 0

## Stat changes: Simple doubles (Explorers of Sky), Contrary flips (main series). Returns the new change.
static func stat_change(t: Mon, stv: int) -> int:
	if has(t, "simple"):
		stv *= 2
	if has(t, "contrary"):
		stv = -stv
	return stv

## After a foe lowered t's stat: Defiant (+2 Attack), Competitive (+2 Sp. Atk).
static func after_stat_drop(d, by: Mon, t: Mon) -> void:
	if by == t or by == null:
		return
	if has(t, "defiant"):
		t.stages.atk = mini(20, int(t.stages.get("atk", 10)) + 2)
		d._msg("%s's Defiant sharply raised its Attack!" % d._nm(t))
	if has(t, "competitive"):
		t.stages.spa = mini(20, int(t.stages.get("spa", 10)) + 2)
		d._msg("%s's Competitive sharply raised its Sp. Atk!" % d._nm(t))

## Flower Veil: Grass-type allies in the room of a Flower Veil Pokémon keep their stats.
static func flower_veil(fs: FloorState, t: Mon) -> bool:
	if not "Grass" in t.types:
		return false
	for o in fs.mons:
		if o.hp > 0 and has(o, "flower veil") and not fs.is_foe(o, t) and FloorState.cheb(o.pos, t.pos) <= 10:
			return true
	return false

## Status rules (Leaf Guard: Explorers of Sky; the others: main series): Leaf Guard in sun, Overcoat vs powder moves, Corrosion lets Poison hit anything.
static func blocks_status_gen4(d, t: Mon, key: String) -> String:
	if key in BAD_STATUSES and has(t, "purifying salt"):
		return "%s's Purifying Salt protects it!"
	if has(t, "shields down") and t.hp * 2 > t.max_hp:
		return "%s's Shields Down protects it!"
	var ter := terrain(d.fs)
	if ter == "electric" and key in ["sleep", "napping", "yawn"] and grounded(t):
		return "%s is protected by the Electric Terrain!"
	if ter == "misty" and key in BAD_STATUSES and grounded(t):
		return "%s is protected by the Misty Terrain!"
	if key == "burn" and has(t, "water bubble"):
		return "%s's Water Bubble prevents burns!"
	if key in ["sleep", "napping", "yawn", "nightmare"] and veil(d.fs, t, "sweet veil"):
		return "%s is protected by Sweet Veil!"
	if key in ["taunt", "encore", "infatuated"] and veil(d.fs, t, "aroma veil"):
		return "%s is protected by Aroma Veil!"
	if has(t, "leaf guard") and d.fs.weather == "sunny" and key in ["sleep", "para", "burn", "poison", "badpoison", "frozen"]:
		return "%s's Leaf Guard protects it in the sunlight!"
	return ""

static func powder_immune(t: Mon, move_name: String) -> bool:
	return move_name in POWDER_MOVES and (has(t, "overcoat") or "Grass" in t.types and false)

## When the user's attack lands: Magician steals, Toxic Chain badly poisons (30%) (Stench is
## Red's terrify, on contact), Cursed Body on the target (30%: the attacker's last move is disabled for 3 turns),
## Electromorphosis charges, Aftermath / Moxie on KOs are handled by the faint hooks.
static func after_hit_gen4(d, m: Mon, t: Mon, move_name: String, dmg: int, t_type: String) -> void:
	var fs: FloorState = d.fs
	if dmg <= 0 or m == t:
		return
	justified(d, t, t_type)
	if t.hp > 0 and has(m, "download") and fs.is_foe(m, t) and fs.rng.randi_range(0, 99) < CONTACT_CHANCE:
		var k := "spa" if t.def > t.spd else "atk"     # SMD: Sp. Atk when the foe's Defense is higher, else Attack
		m.stages[k] = mini(20, int(m.stages.get(k, 10)) + 1)
		d._msg("%s's Download raised its %s!" % [d._nm(m), "Sp. Atk" if k == "spa" else "Attack"])
	if t.hp > 0 and has(m, "poison touch") and FloorState.cheb(m.pos, t.pos) <= 1 and not has(m, "long reach") and fs.rng.randi_range(0, 99) < CONTACT_CHANCE:
		d._apply_eff(m, t, {"status": "poison"}, false)      # Poison Touch (SMD; Red's 12% contact chance)
	if has(m, "magician") and m.held == "" and t.held != "" and t.held != "alertspecs" and not has(t, "sticky hold"):
		m.held = t.held
		t.held = ""
		d._msg("%s's Magician stole an item!" % d._nm(m))
	if has(m, "toxic chain") and t.hp > 0 and fs.rng.randi_range(0, 99) < 30:
		_status(d, t, "badpoison", 20, "Toxic Chain badly poisoned the target!")
	if t.hp > 0 and has(t, "electromorphosis"):
		t.set_meta("electromorph", 1)
		d._msg("%s's Electromorphosis charged it with power!" % d._nm(t))
	if t.hp > 0 and has(t, "cursed body") and move_name != "" and not veil(fs, m, "aroma veil") and fs.rng.randi_range(0, 99) < 30:
		var slot: Dictionary = m.move_by_name(move_name)
		if not slot.is_empty() and not EosItems.has(m, "no_disable"):
			slot.disabled = 3
			d._msg("%s's Cursed Body disabled %s!" % [d._nm(t), move_name])
	if t.hp > 0 and has(t, "anger point") and false:
		pass

## Explorers of Sky (AftermathCheck / TryAftermathExplosion): when a Pokémon with Aftermath is knocked out it
## explodes half the time, unless Damp is on the floor or it's raining. Everyone on the 8 tiles around it takes
## 40 damage (EXPLOSION_FIXED_DAMAGES[1]) and items lying there are destroyed.
const AFTERMATH_CHANCE := 50
const AFTERMATH_DAMAGE := 40

static func aftermath(d, t: Mon) -> void:
	var fs: FloorState = d.fs
	if damp_on_floor(fs) or fs.weather == "rain":
		d._msg("The damp conditions prevented an explosion!")
		return
	d._msg("%s exploded!" % d._nm(t))
	for o in fs.mons.duplicate():
		if o == t or o.hp <= 0 or FloorState.cheb(o.pos, t.pos) > 1:
			continue
		d._hurt(o, AFTERMATH_DAMAGE, null, false)
		d._msg("%s took %d damage!" % [d._nm(o), AFTERMATH_DAMAGE])
		if o.hp <= 0:
			await d.faint(o, null)
	for dy in range(-1, 2):
		for dx in range(-1, 2):
			fs.items.erase(t.pos + Vector2i(dx, dy))

## A Pokémon fainted: Aftermath (above); Moxie may raise the killer's Attack.
static func on_faint(d, t: Mon, killer: Mon) -> void:
	if killer == null or killer == t or killer.hp <= 0:
		return
	if has(t, "innards out"):                   # main-series rule: the HP it had left before the final hit
		var back := int(t.get_meta("hp_before", 0))
		if back > 0:
			d._msg("%s was hurt by Innards Out!" % d._nm(killer))
			d._hurt(killer, back, null, false)
			if killer.hp <= 0:
				await d.faint(killer, null)
				return
	if d.fs.is_foe(killer, t) and (has(killer, "chilling neigh") or has(killer, "grim neigh")):
		var k := "atk" if has(killer, "chilling neigh") else "spa"
		killer.stages[k] = mini(20, int(killer.stages.get(k, 10)) + 1)
		d._msg("%s's %s raised its %s!" % [d._nm(killer), "Chilling Neigh" if k == "atk" else "Grim Neigh", "Attack" if k == "atk" else "Sp. Atk"])
	if has(killer, "beast boost") and d.fs.is_foe(killer, t):
		var best := "atk"
		for k in ["def", "spa", "spd"]:
			if int(killer.get(k)) > int(killer.get(best)):
				best = k
		killer.stages[best] = mini(20, int(killer.stages.get(best, 10)) + 1)
		d._msg("%s's Beast Boost raised its %s!" % [d._nm(killer), {"atk": "Attack", "def": "Defense", "spa": "Sp. Atk", "spd": "Sp. Def"}[best]])
	if has(t, "aftermath") and not has(killer, "mold breaker") \
			and d.fs.rng.randi_range(0, 99) < AFTERMATH_CHANCE:
		await aftermath(d, t)
	if has(killer, "moxie") and d.fs.rng.randi_range(0, 99) < 50:
		killer.stages.atk = mini(20, int(killer.stages.get("atk", 10)) + 1)
		d._msg("%s's Moxie raised its Attack!" % d._nm(killer))

## Critical hit taken: Anger Point maxes Attack.
static func on_crit_taken(d, t: Mon) -> void:
	if has(t, "anger point") and t.hp > 0:
		t.stages.atk = 20
		d._msg("%s's Anger Point maxed its Attack!" % d._nm(t))

## Status move rules: Magic Bounce sends status moves back (main series). Prankster's status moves work twice for
## one PP (Gates to Infinity on, dungeon.gd) and have no effect on Dark types (Rescue Team DX).
static func bounce(t: Mon, m: Mon) -> bool:
	return t != m and has(t, "magic bounce")

static func prankster_fails(m: Mon, t: Mon) -> bool:
	return t != m and has(m, "prankster") and AI.is_type(t, "Dark")

## Gen 4 per-turn effects: Ice Body / Rain Dish-like heals, Dry Skin, Hydration, Poison Heal, Bad Dreams,
## Snow Warning weather, Sand Rush / Slush Rush / Quick Feet speed, Unburden. Called from end_of_turn.
const BAD_DREAMS_DAMAGE := 15                 # ov10_022C4530

static func end_of_turn_gen4(d) -> void:
	var fs: FloorState = d.fs
	terrain_turn(d)
	for m in fs.mons.duplicate():
		if m.hp <= 0:
			continue
		healer(d, m)
		schooling(d, m)
		shields_down(d, m)
		gen8_turn(d, m)
		if has(m, "ice body") and fs.weather == "hail":           # main-series
			d.heal_hp(m, maxi(1, m.max_hp / 16))
		if has(m, "dry skin"):                                    # main-series
			if fs.weather == "rain":
				d.heal_hp(m, maxi(1, m.max_hp / 8))
			elif fs.weather == "sunny":
				d._hurt(m, maxi(1, m.max_hp / 8), null, false)

		if has(m, "hydration") and fs.weather == "rain":   # EoS: ends every bad status condition
			for k in BAD_STATUSES:
				m.status[k] = 0
		if has(m, "poison heal") and (int(m.status.get("poison", 0)) > 0 or int(m.status.get("badpoison", 0)) > 0):
			d.heal_hp(m, maxi(1, m.max_hp / 8))
		if has(m, "bad dreams"):                     # EoS TryActivateBadDreams: 15 to every sleeping foe on the floor
			for o in fs.mons.duplicate():
				if o.hp > 0 and fs.is_foe(m, o) and int(o.status.get("sleep", 0)) > 0:
					d._hurt(o, BAD_DREAMS_DAMAGE, m, false)
					d._msg("%s took %d damage!" % [d._nm(o), BAD_DREAMS_DAMAGE])
					if o.hp <= 0:
						await d.faint(o, m)
		var extra := int(m.get_meta("weather_speed", 0))
		if (has(m, "sand rush") and fs.weather == "sandstorm") or (has(m, "slush rush") and fs.weather == "hail"):
			extra = 1
		if has(m, "quick feet") and HeldItems.has_bad_status(m):
			extra = 1
		if has(m, "unburden") and m.held == "":
			extra = 1                           # EoS GetNumberOfAttacks: Unburden with no held item
		if EosItems.weather_speed(m, str(fs.weather)):
			extra = 1
		m.set_meta("weather_speed", extra)
		for mv in m.moves:
			if int(mv.get("disabled", 0)) > 0:
				mv.disabled = int(mv.disabled) - 1

## Slow Start (Explorers of Sky, TryActivateSlowStart): on every new floor, each Pokémon with it is slowed
## down one stage. Called with the other new-floor checks.
static func slow_start(d) -> void:
	var fs: FloorState = d.fs
	for m in fs.mons:
		if m.hp <= 0 or not has(m, "slow start"):
			continue
		if m.is_team() or fs.can_see(fs.leader, m.pos):
			d._msg("%s is a slow starter!" % d._nm(m))
		m.status.slow = TurnRules.red_turns("slow", fs.rng, m, 8)

## Steadfast (Explorers of Sky, TryActivateSteadfast): cringing or going cross-eyed speeds the Pokémon up one stage.
static func steadfast(d, t: Mon) -> void:
	if t.hp > 0 and has(t, "steadfast"):
		t.status.fast = TurnRules.red_turns("fast", d.fs.rng, t, 8)
		d._msg("%s sped up!" % d._nm(t))

## Regenerator (Super Mystery Dungeon): climbing the stairs to the next floor restores 20% of max HP.
static func regenerator(d, m: Mon) -> void:
	if m.hp > 0 and m.hp < m.max_hp and has(m, "regenerator"):
		d.heal_hp(m, maxi(1, m.max_hp / 5))
		d._msg("%s's Regenerator restored its HP!" % d._nm(m))

## Justified (Gates to Infinity / Super Mystery Dungeon): each hit by a Dark-type move raises its Attack.
static func justified(d, t: Mon, move_type: String) -> void:
	if t.hp > 0 and move_type == "Dark" and has(t, "justified"):
		t.stages.atk = mini(20, int(t.stages.get("atk", 10)) + 1)
		d._msg("%s's Attack rose!" % d._nm(t))

## Telepathy (Super Mystery Dungeon): a teammate's moves don't damage it.
static func telepathy(fs: FloorState, m: Mon, t: Mon, move_name: String) -> bool:
	return move_name != "" and m != t and not fs.is_foe(m, t) and has(t, "telepathy")

## Pickpocket (main-series rule; no Mystery Dungeon game has it): hit by an attacker next to it while holding
## nothing, it takes the attacker's held item. Sticky Hold, Alert Specs and sticky items keep the item.
static func pickpocket(d, m: Mon, t: Mon) -> void:
	if not has(t, "pickpocket") or t.held != "" or m.held == "" or has(m, "sticky hold") or Combat.holds(m, "alertspecs"):
		return
	var sticky = m.get("held_sticky")
	if sticky != null and bool(sticky):
		return
	var nm := str(DB.items.get(m.held, {}).get("name", m.held))
	t.held = m.held
	t.held_n = m.held_n
	m.held = ""
	m.held_n = 1
	d._msg("%s stole %s's %s!" % [d._nm(t), d._nm(m), nm])

## Mummy (Gates to Infinity / Super Mystery Dungeon): an attacker next to it that hits it gets Mummy as its
## ability. Multitype can't be changed (Explorers of Sky).
static func mummy(d, m: Mon, t: Mon) -> void:
	if not has(t, "mummy") or has(m, "mummy") or has(m, "multitype"):
		return
	m.ability = "mummy"
	m.ability2 = ""
	d._msg("%s's ability became Mummy!" % d._nm(m))

## Healer (Super Mystery Dungeon): now and then cures the bad status conditions of teammates next to it
## (Red's 12% chance, each turn).
const BAD_STATUSES := ["poison", "badpoison", "burn", "para", "sleep", "confused", "frozen", "slow", "cringe",
	"cross_eyed", "blinker", "petrified", "infatuated"]

static func healer(d, m: Mon) -> void:
	var fs: FloorState = d.fs
	if not has(m, "healer"):
		return
	for o in fs.mons:
		if o == m or o.hp <= 0 or fs.is_foe(m, o) or FloorState.cheb(m.pos, o.pos) > 1:
			continue
		var bad := false
		for k in BAD_STATUSES:
			if int(o.status.get(k, 0)) > 0:
				bad = true
		if bad and fs.rng.randi_range(0, 99) < CONTACT_CHANCE:
			for k in BAD_STATUSES:
				o.status[k] = 0
			d._msg("%s's Healer cured %s!" % [d._nm(m), d._nm(o)])

## Illusion (Gates to Infinity): a wild Pokémon with it looks like another Pokémon from this floor until it's
## hit. On the team it does nothing.
static func illusion_spawn(d, m: Mon, floor_pk: Array) -> void:
	if m.is_team() or not has(m, "illusion"):
		return
	var pool: Array = []
	for e in floor_pk:
		var sp := str(e[0])
		if sp.substr(0, 4) != m.sp.substr(0, 4) and DB.species.has(sp):
			pool.append(sp)
	if pool.is_empty():
		return
	var sp2: String = pool[d.fs.rng.randi() % pool.size()]
	m.set_meta("illusion_sp", sp2)
	m.set_meta("illusion_name", str(DB.species[sp2].get("name", m.name)))

static func illusion_break(d, m: Mon) -> void:
	if not m.has_meta("illusion_sp"):
		return
	m.remove_meta("illusion_sp")
	m.remove_meta("illusion_name")
	if m.visual:
		m.visual.set_species(MonSprite.look_of(m))
	d._msg("%s's Illusion wore off!" % d._nm(m))

## Anticipation (Explorers of Sky): hitting a foe with a regular attack shows whether that foe has a move that's
## super effective against the Pokémon, or a one-hit KO move (HasSuperEffectiveMoveAgainstUser / ov29_022FB1A8).
const OHKO_MOVES := ["Fissure", "Sheer Cold", "Horn Drill", "Guillotine"]

static func anticipation(d, m: Mon, t: Mon) -> void:
	if not has(m, "anticipation") or not d.fs.is_foe(m, t):
		return
	for s in t.moves:
		var nm := str(s.get("name", ""))
		var mv: Dictionary = DB.moves.get(nm, {})
		if nm in OHKO_MOVES or (str(mv.get("c", "")) != "X" and Combat.type_multiplier(str(mv.get("t", "None")), m.types) > 1.0):
			d._msg("%s appears to be dangerous!" % d._nm(t))
			return

## Rattled (main-series rule; no Mystery Dungeon game has it): hit by a Bug, Ghost or Dark move, or intimidated,
## it speeds up one stage.
static func rattled(d, m: Mon) -> void:
	m.status.fast = TurnRules.red_turns("fast", d.fs.rng, m, 8)
	d._msg("%s's Rattled sped it up!" % d._nm(m))

# ======================================================================== batch 4 (Gen 6)
## Bulletproof (main-series rule): ball and bomb moves don't affect it.
const BALL_BOMB_MOVES := ["Shadow Ball", "Sludge Bomb", "Energy Ball", "Focus Blast", "Aura Sphere", "Seed Bomb",
	"Bullet Seed", "Rock Blast", "Weather Ball", "Zap Cannon", "Octazooka", "Egg Bomb", "Barrage", "Gyro Ball",
	"Ice Ball", "Mist Ball", "Electro Ball", "Acid Spray", "Searing Shot", "Pollen Puff", "Pyro Ball", "Rock Wrecker",
	"Beak Blast", "Magnet Bomb", "Mud Bomb"]

static func bulletproof(t: Mon, move_name: String) -> bool:
	return move_name in BALL_BOMB_MOVES and has(t, "bulletproof")

## Gale Wings (Mystery Dungeon stand-in for priority, as Prankster): at full HP its Flying-type moves are used twice
## for one PP.
static func gale_wings(m: Mon, move_type: String) -> bool:
	return move_type == "Flying" and m.hp >= m.max_hp and has(m, "gale wings")

## Friend Guard (main-series rule): teammates next to it take 25% less damage.
static func friend_guard(fs: FloorState, t: Mon) -> bool:
	for o in fs.mons:
		if o != t and o.hp > 0 and not fs.is_foe(t, o) and FloorState.cheb(o.pos, t.pos) <= 1 and has(o, "friend guard"):
			return true
	return false

## Sweet Veil (Super Mystery Dungeon): it and teammates near it can't fall asleep, nap, get drowsy or have
## nightmares. Aroma Veil (main-series rule): it and teammates next to it can't be Taunted, Encored, Tormented,
## Disabled or infatuated.
static func veil(fs: FloorState, t: Mon, ability: String) -> bool:
	for o in fs.mons:
		if o.hp > 0 and (o == t or (not fs.is_foe(t, o) and FloorState.cheb(o.pos, t.pos) <= 1)) and has(o, ability):
			return true
	return false

## Symbiosis (main-series rule): when a teammate next to it uses up its held item, it hands over its own.
static func symbiosis(d, m: Mon) -> void:
	var fs: FloorState = d.fs
	if m.held != "":
		return
	for o in fs.mons:
		if o != m and o.hp > 0 and not fs.is_foe(m, o) and FloorState.cheb(o.pos, m.pos) <= 1 and has(o, "symbiosis") and o.held != "":
			m.held = o.held
			m.held_n = o.held_n
			o.held = ""
			o.held_n = 1
			d._msg("%s passed its %s to %s!" % [d._nm(o), str(DB.items.get(m.held, {}).get("name", m.held)), d._nm(m)])
			return

## Stance Change (main-series rule, Aegislash): a damaging move switches it to Blade Forme (its Attack / Sp. Atk and
## Defense / Sp. Def swap), King's Shield or a status move back to Shield Forme.
static func stance_change(d, m: Mon, damaging: bool, move_name: String) -> void:
	if not has(m, "stance change"):
		return
	var blade := bool(m.get_meta("blade", false))
	var want := damaging and move_name != "King's Shield"
	if want == blade:
		return
	var a := m.atk; m.atk = m.def; m.def = a
	var s2 := m.spa; m.spa = m.spd; m.spd = s2
	m.set_meta("blade", want)
	d._msg("%s changed to %s Forme!" % [d._nm(m), "Blade" if want else "Shield"])

# ======================================================================== batch 5
## Fairy Aura / Dark Aura (Super Mystery Dungeon: "Dark-type moves of all Pokémon become more powerful!"): while one
## is on the floor, every Pokémon's moves of that type do 4/3 damage; Aura Break on the floor turns it into 3/4.
static func aura_factor(fs: FloorState, aura: String) -> float:
	var on := false
	var brk := false
	for o in fs.mons:
		if o.hp <= 0:
			continue
		if has(o, aura):
			on = true
		if has(o, "aura break"):
			brk = true
	if not on:
		return 1.0
	return 0.75 if brk else 4.0 / 3.0

## Battery (main-series rule): teammates next to it do 1.3x damage with special moves.
static func battery(fs: FloorState, att: Mon) -> bool:
	for o in fs.mons:
		if o != att and o.hp > 0 and not fs.is_foe(att, o) and FloorState.cheb(o.pos, att.pos) <= 1 and has(o, "battery"):
			return true
	return false

## Cheek Pouch (main-series rule): eating a Berry also restores 1/3 of max HP.
static func cheek_pouch(d, m: Mon) -> void:
	if has(m, "cheek pouch") and m.hp < m.max_hp:
		d.heal_hp(m, maxi(1, m.max_hp / 3))
		d._msg("%s's Cheek Pouch restored its HP!" % d._nm(m))

## Dancer (main-series rule): when a Pokémon next to it uses a dance move, it dances too.
const DANCE_MOVES := ["Swords Dance", "Dragon Dance", "Quiver Dance", "Feather Dance", "Petal Dance", "Teeter Dance",
	"Lunar Dance", "Fiery Dance", "Revelation Dance", "Victory Dance", "Aqua Step"]

static func dancers(d, m: Mon, move_name: String) -> Array:
	var out: Array = []
	if not move_name in DANCE_MOVES or m.has_meta("dancing"):
		return out
	for o in d.fs.mons:
		if o != m and o.hp > 0 and FloorState.cheb(o.pos, m.pos) <= 1 and has(o, "dancer"):
			out.append(o)
	return out

## Schooling (main-series rule, Wishiwashi from Lv. 20): above 1/4 of its max HP it's in School Form, with School
## Form's base stats (Attack 140, Defense 130, Sp. Atk 140, Sp. Def 135; PokeAPI pokemon 10127).
const SCHOOL_BASE := {"atk": 140, "def": 130, "spa": 140, "spd": 135}

static func schooling(d, m: Mon) -> void:
	if not has(m, "schooling") or m.level < 20:
		return
	var want := m.hp * 4 > m.max_hp
	if want == bool(m.get_meta("school", false)):
		return
	m.set_meta("school", want)
	if want:
		for k in SCHOOL_BASE:
			m.set(k, int(floor(2 * int(SCHOOL_BASE[k]) * m.level / 100.0)) + 5)
		d._msg("%s formed a school!" % d._nm(m))
	else:
		var hp := m.hp
		DB.recalc(m)
		m.hp = hp
		d._msg("%s stopped schooling!" % d._nm(m))

## Frisk (Explorers of Sky, TryActivateFrisk): a team member's regular attack on a wild Pokémon shows the item it
## holds. (Sky's other message, for a foe that may drop a Treasure Box, needs Sky's drop tables, which the remake
## doesn't use.)
static func frisk(d, m: Mon, t: Mon) -> void:
	if not has(m, "frisk") or not m.is_team() or t.is_team() or t.held == "" or t.hp <= 0:
		return
	d._msg("%s was frisked! It's holding one %s!" % [d._nm(t), str(DB.items.get(t.held, {}).get("name", t.held))])

# ======================================================================== batch 6 (Gen 7)
## Triage (Mystery Dungeon stand-in for priority, as Prankster): its healing moves are used twice for one PP.
const HEAL_MOVES := ["Recover", "Soft-Boiled", "Milk Drink", "Synthesis", "Morning Sun", "Moonlight", "Roost",
	"Slack Off", "Heal Order", "Wish", "Heal Pulse", "Floral Healing", "Shore Up", "Swallow", "Life Dew", "Jungle Healing",
	"Lunar Blessing", "Rest"]

## Wimp Out / Emergency Exit: a hit that drops it below half HP warps it away, once per floor.
static func wimp_out(d, t: Mon, hp_before: int) -> void:
	if t.hp <= 0 or not (has(t, "wimp out") or has(t, "emergency exit")):
		return
	if hp_before * 2 < t.max_hp or t.hp * 2 >= t.max_hp:
		return
	var fid: int = d.fs.get_instance_id()
	if int(t.get_meta("wimp_fs", 0)) == fid:
		return
	t.set_meta("wimp_fs", fid)
	d._msg("%s fled from danger!" % d._nm(t))
	SpecialMoves.warp(d, t)

## Disguise (main-series rule, Mimikyu): the first damaging hit on each floor only busts the disguise and costs 1/8
## of its max HP.
static func disguise(d, t: Mon, dmg: int) -> int:
	if dmg <= 0 or not has(t, "disguise"):
		return dmg
	var fid: int = d.fs.get_instance_id()
	if int(t.get_meta("disguise_fs", 0)) == fid:
		return dmg
	t.set_meta("disguise_fs", fid)
	d._msg("Its disguise served it as a decoy!")
	return maxi(1, t.max_hp / 8)

## Shields Down (main-series rule, Minior): Meteor Form above half HP (its species stats, no status conditions),
## Core Form at half or below (PokeAPI minior-red: Attack 100, Defense 60, Sp. Atk 100, Sp. Def 60).
const CORE_BASE := {"atk": 100, "def": 60, "spa": 100, "spd": 60}

static func shields_down(d, m: Mon) -> void:
	if not has(m, "shields down"):
		return
	var core := m.hp * 2 <= m.max_hp
	if core == bool(m.get_meta("core", false)):
		return
	m.set_meta("core", core)
	if core:
		for k in CORE_BASE:
			m.set(k, int(floor(2 * int(CORE_BASE[k]) * m.level / 100.0)) + 5)
		d._msg("%s's shell broke away!" % d._nm(m))
	else:
		var hp := m.hp
		DB.recalc(m)
		m.hp = hp
		d._msg("%s's shell is back!" % d._nm(m))

## Terrains (the remake's floor status for the Tapus' Surges, main-series effects): set by a Surge for 20 turns.
## They work on grounded Pokémon (not Flying types or Levitate).
const SURGES := {"electric surge": "electric", "psychic surge": "psychic", "grassy surge": "grassy", "misty surge": "misty"}
const TERRAIN_TURNS := 20
const TERRAIN_START := {"electric": "An electric current runs across the floor!", "psychic": "The floor got weird!",
	"grassy": "Grass grew to cover the floor!", "misty": "Mist swirls around the floor!"}
const TERRAIN_END := {"electric": "The electricity disappeared from the floor.", "psychic": "The weirdness disappeared from the floor!",
	"grassy": "The grass disappeared from the floor.", "misty": "The mist disappeared from the floor."}

static func grounded(m: Mon) -> bool:
	return not AI.is_type(m, "Flying") and not has(m, "levitate")

static func terrain(fs: FloorState) -> String:
	return str(fs.get_meta("terrain", "")) if fs != null else ""

static func terrain_factor(fs: FloorState, att: Mon, def: Mon, t: String) -> float:
	match terrain(fs):
		"electric":
			return 1.3 if t == "Electric" and grounded(att) else 1.0
		"psychic":
			return 1.3 if t == "Psychic" and grounded(att) else 1.0
		"grassy":
			return 1.3 if t == "Grass" and grounded(att) else 1.0
		"misty":
			return 0.5 if t == "Dragon" and grounded(def) else 1.0
	return 1.0

## Each turn: a Surge Pokémon sets its terrain once per floor; the terrain counts down; Grassy Terrain heals.
static func terrain_turn(d) -> void:
	var fs: FloorState = d.fs
	var fid := fs.get_instance_id()
	for m in fs.mons:
		if m.hp <= 0 or int(m.get_meta("surge_fs", 0)) == fid:
			continue
		for a in SURGES:
			if has(m, a):
				m.set_meta("surge_fs", fid)
				fs.set_meta("terrain", SURGES[a])
				fs.set_meta("terrain_turns", TERRAIN_TURNS)
				d._msg(TERRAIN_START[SURGES[a]])
	var ter := terrain(fs)
	if ter == "":
		return
	if ter == "grassy":
		for m in fs.mons:
			if m.hp > 0 and m.hp < m.max_hp and grounded(m):
				d.heal_hp(m, maxi(1, m.max_hp / 16))
	var n := int(fs.get_meta("terrain_turns", 0)) - 1
	fs.set_meta("terrain_turns", n)
	if n <= 0:
		fs.remove_meta("terrain")
		d._msg(TERRAIN_END[ter])

# ======================================================================== batch 7
## Soul-Heart (main-series rule): each time a Pokémon on the floor faints, its Sp. Atk goes up.
static func soul_heart(d, t: Mon) -> void:
	for o in d.fs.mons:
		if o != t and o.hp > 0 and has(o, "soul heart"):
			o.stages.spa = mini(20, int(o.stages.get("spa", 10)) + 1)
			d._msg("%s's Soul-Heart raised its Sp. Atk!" % d._nm(o))

## Ball Fetch (stand-in for the failed Poké Ball): holding nothing, it catches a thrown item that lands next to it.
static func ball_fetch(d, id: String, at: Vector2i) -> bool:
	for o in d.fs.mons:
		if o.hp > 0 and o.held == "" and FloorState.cheb(o.pos, at) <= 1 and has(o, "ball fetch"):
			o.held = id
			o.held_n = 1
			d._msg("%s fetched the %s!" % [d._nm(o), DB.item_name(id)])
			return true
	return false

# ======================================================================== batch 8 (Gen 8, main-series rules adapted)
const LATER_SOUND_MOVES := ["Boomburst", "Overdrive", "Hyper Voice", "Bug Buzz", "Snarl", "Round", "Echoed Voice",
	"Chatter", "Disarming Voice", "Sparkling Aria", "Clanging Scales", "Uproar", "Relic Song", "Torch Song"]

## A Pokémon with the ability next to m (or m itself when self_too).
static func ally_near(fs: FloorState, m: Mon, ability: String, self_too: bool) -> bool:
	if self_too and has(m, ability):
		return true
	for o in fs.mons:
		if o != m and o.hp > 0 and not fs.is_foe(m, o) and FloorState.cheb(o.pos, m.pos) <= 1 and has(o, ability):
			return true
	return false

## Perish Body: an attacker next to it that hits it -- both get a 3-turn Perish count.
static func perish_body(d, m: Mon, t: Mon) -> void:
	if not has(t, "perish body") or m.has_status("perish"):
		return
	m.status["perish"] = 3
	if not t.has_status("perish"):
		t.status["perish"] = 3
	d._msg("Both Pokémon will faint in three turns!")

## Wandering Spirit: an attacker next to it swaps abilities with it.
static func wandering_spirit(d, m: Mon, t: Mon) -> void:
	if not has(t, "wandering spirit") or has(m, "wandering spirit") or has(m, "multitype"):
		return
	var a := [m.ability, m.ability2]
	m.ability = t.ability
	m.ability2 = t.ability2
	t.ability = str(a[0])
	t.ability2 = str(a[1])
	d._msg("%s swapped abilities with %s!" % [d._nm(t), d._nm(m)])

## Gulp Missile: using Surf or Dive, Cramorant catches something to spit at the next foe that hits it.
static func gulp_missile(m: Mon, move_name: String) -> void:
	if move_name in ["Surf", "Dive"] and has(m, "gulp missile"):
		m.set_meta("gulp", true)

## Ice Face: the first physical hit on each floor only breaks the ice; hail or snow brings it back.
static func ice_face(d, t: Mon, dmg: int, physical: bool) -> int:
	if dmg <= 0 or not physical or not has(t, "ice face") or bool(t.get_meta("ice_broken", false)):
		return dmg
	t.set_meta("ice_broken", true)
	d._msg("%s's ice face took the hit!" % d._nm(t))
	return 0

## Ripen: Berries it eats work twice as well (HP they restore is doubled).
static func ripen_heal(m: Mon, amt: int) -> int:
	return amt * 2 if bool(m.get_meta("eating_berry", false)) and has(m, "ripen") else amt

## Each turn: Hunger Switch flips Morpeko's mode; Ice Face comes back in hail / snow, and on a new floor;
## Intrepid Sword / Dauntless Shield raise Attack / Defense once per floor.
static func gen8_turn(d, m: Mon) -> void:
	var fs: FloorState = d.fs
	var fid: int = fs.get_instance_id()
	m.remove_meta("eating_berry")
	if has(m, "supersweet syrup") and int(m.get_meta("syrup_fs", 0)) != fid:
		m.set_meta("syrup_fs", fid)
		for o in fs.mons:
			if o.hp > 0 and fs.is_foe(m, o) and FloorState.cheb(o.pos, m.pos) <= 1:
				o.stages.eva = maxi(0, int(o.stages.get("eva", 10)) - 1)
		d._msg("A supersweet aroma wafted from %s!" % d._nm(m))
	if has(m, "zero to hero") and not bool(m.get_meta("hero", false)):
		if int(m.get_meta("first_fs", 0)) == 0:
			m.set_meta("first_fs", fid)
		elif int(m.get_meta("first_fs", 0)) != fid:
			m.set_meta("hero", true)
			for k in HERO_BASE:
				m.set(k, int(floor(2 * int(HERO_BASE[k]) * m.level / 100.0)) + 5)
			d._msg("%s underwent a heroic transformation!" % d._nm(m))
	if has(m, "hunger switch"):
		m.set_meta("hangry", not bool(m.get_meta("hangry", false)))
	if has(m, "ice face") and (fs.weather in ["hail", "snow"] or int(m.get_meta("ice_fs", 0)) != fid):
		m.set_meta("ice_fs", fid)
		m.set_meta("ice_broken", false)
	for pair in [["intrepid sword", "atk", "Attack"], ["dauntless shield", "def", "Defense"]]:
		if has(m, pair[0]) and int(m.get_meta("boost_fs", 0)) != fid:
			m.set_meta("boost_fs", fid)
			m.stages[pair[1]] = mini(20, int(m.stages.get(pair[1], 10)) + 1)
			d._msg("%s's %s raised its %s!" % [d._nm(m), str(pair[0]).capitalize(), pair[2]])

# ======================================================================== batch 9 (Gen 9, main-series rules adapted)
const WIND_MOVES := ["Gust", "Twister", "Hurricane", "Icy Wind", "Air Cutter", "Heat Wave", "Petal Blizzard",
	"Fairy Wind", "Whirlwind", "Tailwind", "Blizzard", "Sandstorm", "Bleakwind Storm", "Wildbolt Storm", "Sandsear Storm",
	"Springtide Storm"]
const SLICING_MOVES := ["Cut", "Slash", "Razor Leaf", "Fury Cutter", "Air Cutter", "Leaf Blade", "Night Slash",
	"X-Scissor", "Psycho Cut", "Air Slash", "Cross Poison", "Sacred Sword", "Razor Shell", "Secret Sword", "Solar Blade",
	"Aqua Cutter", "Bitter Blade", "Ceaseless Edge", "Stone Axe", "Kowtow Cleave", "Population Bomb", "Behemoth Blade",
	"Psyblade", "Mighty Cleave", "Tachyon Cutter"]
## Palafin Hero Form (PokeAPI pokemon 10256).
const HERO_BASE := {"atk": 160, "def": 97, "spa": 106, "spd": 87}

static func set_terrain(d, ter: String) -> void:
	d.fs.set_meta("terrain", ter)
	d.fs.set_meta("terrain_turns", TERRAIN_TURNS)
	d._msg(TERRAIN_START[ter])

## A Pokémon on the floor other than m has the Ruin ability (and m itself doesn't).
static func ruin_near(fs: FloorState, m: Mon, ability: String) -> bool:
	if has(m, ability):
		return false
	for o in fs.mons:
		if o != m and o.hp > 0 and has(o, ability):
			return true
	return false

## Supreme Overlord: teammates fainted on this expedition (the team's), or this floor's fainted wild Pokémon.
static func overlord_count(d, m: Mon) -> int:
	if m.is_team():
		return int(d.get_meta("team_fainted", 0))
	return int(d.fs.get_meta("foes_fainted", 0))

## Harvest: after eating a Berry, 50% (sunny: always) it gets the same Berry back as its held item.
static func harvest(d, m: Mon, id: String) -> void:
	if not has(m, "harvest") or m.held != "":
		return
	if d.fs.weather == "sunny" or d.fs.rng.randi_range(0, 99) < 50:
		m.held = id
		m.held_n = 1
		d._msg("%s harvested a %s!" % [d._nm(m), DB.item_name(id)])

## Good as Gold: others' status moves don't affect it.
static func good_as_gold(m: Mon, t: Mon) -> bool:
	return t != m and has(t, "good as gold")

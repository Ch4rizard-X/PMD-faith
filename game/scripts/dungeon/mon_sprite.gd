class_name MonSprite
extends Node2D
## Draws one Pokémon from its SpriteCollab-style sheet (8 facing rows, frame durations at 60 fps)
## plus the team/enemy shadow marker.

const ONESHOT := ["Attack", "Hurt", "Shoot", "Charge", "Strike", "Eat", "Hop", "Faint"]
## Anims that repeat; every other anim (move poses such as Swing, Rotate, Double) plays once then returns to Idle.
const LOOPING := ["Idle", "Walk", "Sleep", "EventSleep", "Laying", "Float", "Hover", "Sit", "Swim"]
const FALLBACK := {"Shoot": "Attack", "Charge": "Attack", "Strike": "Attack", "Eat": "Idle", "Faint": "Hurt", "Hop": "Idle"}
const SIZES := ["small", "medium", "large"]

var mon: Mon
var man: Dictionary = {}
var anim := "Idle"
var t0 := 0.0
var hold_last := false
var fade := 1.0
var flash := 0.0
var sparkle := 0.0                 # shiny sparkle (seconds left)
var bob := Vector2.ZERO
var _mark_tex: Texture2D
var _mark_off := Vector2.ZERO
var _mark_vx := {}                   # the shadow marker for the 3D view: {tex, pos, col}
## 3D view (scripts/dungeon/voxel): the frame drawn last, and whether the 2D body is hidden (the shadow
## marker and the shiny sparkle still draw on the floor).
static var body_hidden := false
## 3D view: how tall a pixel of a standing figure is in the (squashed) 2D world, so effects, status icons and
## numbers drawn in 2D line up with the figure's body (voxel_view.fig_k(); 1.0 in 2D).
static var fig_k := 1.0
var vx := {}

## A point given relative to the sprite (like the 2D body: (0, -16) = head height) where it is on the 3D figure:
## heights above the feet are stretched by fig_k. In 2D just position + local.
static func fig_point(v, local: Vector2) -> Vector2:
	if not body_hidden or v == null or v.vx.is_empty():
		return v.position + local
	var g := float(v.vx.ground)
	return v.position + Vector2(local.x, g - (g - local.y) * fig_k)

## The species a Pokémon looks like (Red's apparentID): Transform's disguise, then Illusion, then a Deoxys forme
## look, else its own species.
static func look_of(m: Mon) -> String:
	for k in ["transform_sp", "illusion_sp", "deoxys_look"]:
		if m.has_meta(k):
			return str(m.get_meta(k))
	return str(m.sp)

func setup(m: Mon) -> void:
	mon = m
	m.visual = self
	set_species(look_of(m))
	z_index = 2

func set_species(sp: String) -> void:
	man = DB.sprites.get(sp, DB.sprites.get(sp.substr(0, 4), {}))
	material = Shiny.material(sp) if mon != null and Shiny.is_shiny(mon) else null
	var size_i := int(DB.marks.get("size", {}).get(sp.substr(0, 4), man.get("sh", 1)))
	size_i = clampi(size_i, 0, 2)
	var side := "team" if mon and _team_mark(mon) else "enemy"
	var k: String = side + "_" + SIZES[size_i]
	_mark_tex = DB.tex("res://assets/ui/mark_%s.png" % k)
	var o: Array = DB.marks.get("off", {}).get(k, [0, 0])
	_mark_off = Vector2(o[0], o[1])
	queue_redraw()

func play(a: String, hold := false) -> void:
	anim = a
	hold_last = hold
	t0 = Time.get_ticks_msec() / 1000.0

func anim_length(a: String) -> float:
	var A := _anim(a)
	if A.is_empty():
		return 0.0
	var tot := 0
	for d in A.dur:
		tot += int(d)
	return tot / 60.0

func has_anim(a: String) -> bool:
	return man.get("anims", {}).has(a)

## How far (px) the sprite's current pose floats above its shadow: the gap between the lowest visible pixel
## of the anim's last frame and the shadow. Flyers (Skarmory, Zubat ...) without a Faint anim use it to
## come down to the ground when they faint instead of vanishing in mid-air.
func height_above_ground(a: String) -> float:
	var A := _anim(a)
	if A.is_empty():
		return 0.0
	var tex := DB.tex("res://assets/sp/" + str(A.get("s", man.get("sheet", ""))))
	if tex == null:
		return 0.0
	var w := int(A.w)
	var h := int(A.h)
	var f := maxi(0, A.dur.size() - 1)
	var row := mini(mon.facing, int(A.rows) - 1)
	var x0 := int(A.get("x", 0)) + f * w
	var y0 := int(A.y) + row * h
	if A.has("cols"):
		var cols := maxi(1, int(A.cols))
		x0 = int(A.get("x", 0)) + (f % cols) * w
		y0 = int(A.y) + (f / cols) * int(A.rows) * h + row * h
	var img := tex.get_image()
	if img == null or x0 + w > img.get_width() or y0 + h > img.get_height():
		return 0.0
	if img.is_compressed():
		img = img.duplicate()
		img.decompress()
	var bottom := -1
	for yy in range(h - 1, -1, -1):
		for xx in range(0, w, 2):
			if img.get_pixel(x0 + xx, y0 + yy).a > 0.1:
				bottom = yy
				break
		if bottom >= 0:
			break
	if bottom < 0:
		return 0.0
	var ground := 4.0
	var shd: Array = man.get("shd", [])
	if shd.size() > 0:
		ground = float(shd[mini(mon.facing, shd.size() - 1)][1])
	var feet := -h / 2.0 - 2.0 + bottom + 1.0
	return maxf(0.0, ground - feet)

func _anim(a: String) -> Dictionary:
	var anims: Dictionary = man.get("anims", {})
	if anims.has(a):
		return anims[a]
	if FALLBACK.has(a) and anims.has(FALLBACK[a]):
		return anims[FALLBACK[a]]
	return anims.get("Idle", {})

func _process(dt: float) -> void:
	if sparkle > 0.0:
		sparkle = maxf(0.0, sparkle - dt)
	queue_redraw()

func _draw() -> void:
	if man.is_empty() or mon == null:
		return
	var a := anim
	if mon.alive() and mon.has_status("sleep") and a == "Idle" and man.anims.has("Sleep"):
		a = "Sleep"
	var A := _anim(a)
	if A.is_empty():
		return
	var sheet_name: String = A.get("s", man.sheet)
	var tex := DB.tex("res://assets/sp/" + sheet_name)
	if tex == null:
		return
	var dur: Array = A.dur
	var total := 0
	for d in dur:
		total += int(d)
	var t := int((Time.get_ticks_msec() / 1000.0 - t0) * 60.0)
	if not (a in LOOPING) and not hold_last and t >= total:
		anim = "Idle"
		t0 = Time.get_ticks_msec() / 1000.0
		A = _anim("Idle")
		dur = A.dur
		total = 0
		for d in dur:
			total += int(d)
		t = 0
		sheet_name = A.get("s", man.sheet)
		tex = DB.tex("res://assets/sp/" + sheet_name)
	elif hold_last and t >= total:
		t = total - 1
	t = posmod(t, maxi(total, 1))
	var f := 0
	var acc := 0
	while f < dur.size():
		acc += int(dur[f])
		if t < acc:
			break
		f += 1
	f = mini(f, dur.size() - 1)
	var row := mini(mon.facing, int(A.rows) - 1)
	var w := int(A.w)
	var h := int(A.h)
	var mod := Color(1, 1, 1, fade)
	if flash > 0.0:
		mod = Color(1.0 + flash, 1.0 + flash, 1.0 + flash, fade)
	if mon and not mon.is_team() and TurnRules.deoxys_form(mon) != "":
		mod.a *= 0.5                  # Red: a wild Deoxys Forme is see-through (sprite mask 0x400, blend 8/8)
	if Awaken.is_awake(mon):          # DX: an Awakened Pokémon glows
		var pl := 0.5 + 0.5 * sin(Time.get_ticks_msec() / 160.0)
		mod = Color(mod.r * (1.0 + 0.45 * pl), mod.g * (1.0 + 0.3 * pl), mod.b * (1.0 - 0.15 * pl), mod.a)
	# shadow marker
	if _mark_tex:
		var shd: Array = man.get("shd", [])
		var fp := Vector2(0, 4)
		if shd and shd.size() > 0:
			var e: Array = shd[mini(mon.facing, shd.size() - 1)]
			fp = Vector2(e[0], e[1])
		var mpos := (fp + Vector2(0, 1) + _mark_off + Vector2(0, -2)).round()
		var mcol := Color(1, 1, 1, fade * (1.0 if _team_mark(mon) else 0.6))
		var mtex := _mark_tex
		if mon.get_meta("coop_p2", false) and _team_mark(mon):
			mtex = p2_mark(_mark_tex)        # 2-player: player 2's Pokémon (the remake's own marker colour)
		_mark_vx = {"tex": mtex, "pos": mpos, "col": mcol}
		if not body_hidden:                  # the 3D view lays the marker on its floor (voxel_view._sync_figures)
			draw_texture(mtex, mpos, mcol)
	var src := Rect2(int(A.get("x", 0)) + f * w, int(A.y) + row * h, w, h)
	if A.has("cols"):        # frames wrap onto further lines (sheets wider than 4096 px)
		var cols := maxi(1, int(A.cols))
		src.position = Vector2(int(A.get("x", 0)) + (f % cols) * w, int(A.y) + (f / cols) * int(A.rows) * h + row * h)
	var dst := Rect2((Vector2(-w / 2.0, -h / 2.0 - 2.0) + bob).round(), Vector2(w, h))
	if mon and (mon.has_status("para") or mon.has_status("petrified") or mon.has_status("shadow_hold")):
		# Red (dungeon_mon_sprite_render.c): a paralysed / petrified Pokémon shakes, x += frame counter & 2
		dst.position.x += float(int(Time.get_ticks_msec() * 0.06) & 2)
	var gnd := 4.0
	var shd2: Array = man.get("shd", [])
	if shd2.size() > 0:
		gnd = float(shd2[mini(mon.facing, shd2.size() - 1)][1])
	# the 3D figure stands on the middle of its shadow marker ('shd' places the marker's top-left corner)
	if _mark_tex and not _mark_vx.is_empty():
		gnd = float(_mark_vx.pos.y) + _mark_tex.get_height() / 2.0
	else:
		gnd += 3.0
	vx ={"path": "res://assets/sp/" + sheet_name, "src": src, "dst": dst, "mod": mod, "ground": gnd, "mark": _mark_vx}
	if not body_hidden:
		draw_texture_rect_region(tex, dst, src, mod)
	if sparkle > 0.0:                # four twinkling stars around the shiny
		if body_hidden:
			draw_set_transform(Vector2(0, gnd * (1.0 - fig_k)), 0.0, Vector2(1, fig_k))
		var k := 1.6 - sparkle
		for i in 4:
			var ph := k * 3.0 - i * 0.35
			if ph < 0.0 or ph > 1.0:
				continue
			var ang := i * PI / 2.0 + 0.6
			var c := Vector2(cos(ang), sin(ang)) * (8.0 + 6.0 * ph) + Vector2(0, -h / 4.0)
			var r := 3.0 * sin(ph * PI)
			var col := Color(1.0, 1.0, 0.85, 1.0)
			draw_line(c - Vector2(r, 0), c + Vector2(r, 0), col, 1.0)
			draw_line(c - Vector2(0, r), c + Vector2(0, r), col, 1.0)

static var _p2_marks := {}

## Red's yellow team marker recoloured blue for player 2 (same shading: the yellow's red channel becomes blue).
static func p2_mark(t: Texture2D) -> Texture2D:
	if t == null:
		return t
	var k := t.get_rid().get_id()
	if not _p2_marks.has(k):
		var img := t.get_image()
		if img == null:
			return t
		img = img.duplicate()
		if img.is_compressed():
			img.decompress()
		for y in img.get_height():
			for x in img.get_width():
				var c := img.get_pixel(x, y)
				if c.a > 0.0:
					img.set_pixel(x, y, Color(0.0, c.g * 0.55, c.r, c.a))
		_p2_marks[k] = ImageTexture.create_from_image(img)
	return _p2_marks[k]

## Red (dungeon_mon_sprite_render.c): team members, decoys and experience-locked guests / rescue clients
## (IsExperienceLocked or monsterBehavior 1) all get the team-coloured shadow marker.
static func _team_mark(m: Mon) -> bool:
	if m.is_team() or m.side == "client":
		return true
	return m.get_meta("client", false) or m.has_meta("job_id") or m.has_meta("escort_job") or m.has_status("decoy")

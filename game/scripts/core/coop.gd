extends RefCounted
## (No class_name: a new one can't ship in a script patch. Loaded with preload("res://scripts/core/coop.gd").)
## Same-screen 2-player (the remake's own feature, not in Red): with a second controller connected (Game
## Options > Dungeon > 2-player), player 2 plays the partner. Each partner turn the game waits for player 2,
## who moves, attacks, picks a move or opens the menu exactly as player 1 does (the dungeon briefly treats the
## partner as the one in control). The rest of the time player 2's controller does nothing.
##
## Input: controller buttons in the input map are bound to one controller at a time (the one whose turn it
## is), so held buttons and menus follow the right player. On player 2's turn the keyboard and the touch
## screen are set aside too (player 1 can't play player 2's turn); a Gate node drops their events.

static var p2_turn := false
static var _bound := -2                     # controller the joypad events are bound to (-2 = untouched)
static var _keys := {}                      # action -> keyboard events set aside during player 2's turn
static var _gate: Node = null

static func wanted() -> bool:
	return bool(Game.settings.get("coop", true))

static var test_pads: Array = []             # tests: pretend these controllers are connected

## Controllers that have been used like a game controller (a stick, X / Y, a shoulder button, Start or
## Select), in the order they were first used. A TV remote also counts as a "joypad" on Android but only has
## a D-pad, OK and Back, so it never gets in here, and player 1 is the first controller actually played.
static var seen: Array = []
const PAD_ONLY := [JOY_BUTTON_X, JOY_BUTTON_Y, JOY_BUTTON_LEFT_SHOULDER, JOY_BUTTON_RIGHT_SHOULDER,
	JOY_BUTTON_START, JOY_BUTTON_BACK, JOY_BUTTON_LEFT_STICK, JOY_BUTTON_RIGHT_STICK]

## Game (autoload) passes every input event here.
static func note(e: InputEvent) -> void:
	var dev := -99
	if e is InputEventJoypadButton and e.pressed and e.button_index in PAD_ONLY:
		dev = e.device
	elif e is InputEventJoypadMotion and absf(e.axis_value) > 0.6:
		dev = e.device
	if dev != -99 and not dev in seen:
		seen.append(dev)

static func pads() -> Array:
	if not test_pads.is_empty():
		return test_pads
	var on := Input.get_connected_joypads()
	return seen.filter(func(d): return d in on)

## Two controllers in use and the option on.
static func enabled() -> bool:
	return wanted() and pads().size() >= 2

static func p1_dev() -> int:
	var p := pads()
	return int(p[0]) if p.size() > 0 else 0

static func p2_dev() -> int:
	var p := pads()
	return int(p[1]) if p.size() > 1 else -1

## Bind the controller buttons to player 1 (p2 = false) or player 2, and set the keyboard aside on player 2's
## turn. Held actions are released so nothing carries over between players.
static func set_turn(p2: bool) -> void:
	p2_turn = p2
	var dev := p2_dev() if p2 else p1_dev()
	_bind_joypads(dev)
	if p2:
		for act in InputMap.get_actions():
			var ks: Array = []
			for ev in InputMap.action_get_events(act):
				if ev is InputEventKey:
					ks.append(ev)
			if not ks.is_empty():
				_keys[act] = ks
				for ev in ks:
					InputMap.action_erase_event(act, ev)
	else:
		_restore_keys()
	for act in InputMap.get_actions():
		Input.action_release(act)

## Player 1 alone again (the option off, a controller unplugged, or the dungeon over): every controller works
## as before.
static func reset() -> void:
	p2_turn = false
	_restore_keys()
	if _bound != -2:
		_bind_joypads(-1)
		_bound = -2
	if _gate and is_instance_valid(_gate):
		_gate.queue_free()
	_gate = null

## Called each turn: binds player 1's controller and adds the Gate while 2-player is on, undoes it otherwise.
static func sync(tree: SceneTree) -> void:
	if not enabled():
		if _bound != -2 or p2_turn:
			reset()
		return
	if not p2_turn:
		_bind_joypads(p1_dev())                 # every turn: Controls.apply() may have rebuilt the input map
	if _gate == null or not is_instance_valid(_gate):
		_gate = Gate.new()
		_gate.name = "CoopGate"
		_gate.coop = load("res://scripts/core/coop.gd")
		tree.root.add_child.call_deferred(_gate)

static func _bind_joypads(dev: int) -> void:
	for act in InputMap.get_actions():
		for ev in InputMap.action_get_events(act):
			if ev is InputEventJoypadButton or ev is InputEventJoypadMotion:
				ev.device = dev
	_bound = dev

static func _restore_keys() -> void:
	for act in _keys:
		if InputMap.has_action(act):
			for ev in _keys[act]:
				if not InputMap.action_has_event(act, ev):
					InputMap.action_add_event(act, ev)
	_keys.clear()

## Sits last under the root so it sees input first: on player 2's turn it drops keyboard, mouse and touch
## events (player 1's), so the touch buttons and menus don't take player 2's turn.
class Gate extends Node:
	var coop: Script = null

	func _ready() -> void:
		get_tree().root.child_order_changed.connect(_to_end)
		_to_end()

	func _to_end() -> void:
		var r := get_tree().root if is_inside_tree() else null
		if r and get_index() != r.get_child_count() - 1:
			r.move_child.call_deferred(self, -1)

	func _input(e: InputEvent) -> void:
		if coop == null or not coop.p2_turn:
			return
		if e is InputEventJoypadButton or e is InputEventJoypadMotion:
			if e.device != coop.p2_dev():
				get_viewport().set_input_as_handled()
			return
		get_viewport().set_input_as_handled()

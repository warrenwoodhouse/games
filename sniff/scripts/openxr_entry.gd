extends Node
## OPTIONAL native Meta Quest VR entry via OpenXR.
##
## Sniff is fully playable WITHOUT a headset (keyboard/mouse, gamepad,
## touch) and that remains the default everywhere. This script only
## initialises OpenXR on a native Android/Quest build (or when launched
## with the --xr command-line flag on desktop for testing). On web,
## Quest/Cardboard go through WebXR instead (scripts/webxr_entry.gd).
## If OpenXR is missing or fails to start, we fall back cleanly to the
## normal flat-screen game - nothing breaks, no headset required.
##
## Requires (Quest native build): the Godot OpenXR Vendors plugin
## (Meta Quest support) enabled in the editor and an Android export.
## See docs/QUEST-VR.md. Controller action names below ("primary",
## "trigger", "grip") are the default Godot OpenXR action-map names;
## if you edit the action map, keep those names or update them here.

## Set false in the editor if you want Quest builds to start flat and
## only enter VR from a menu button you add yourself.
@export var auto_start_on_quest: bool = true

var openxr_interface: XRInterface
var xr_active: bool = false

var _player: Node
var _flat_camera: Camera3D
var _xr_camera: XRCamera3D
var _left_controller: XRController3D
var _right_controller: XRController3D
var _sniff_held_by_xr: bool = false
var _sprint_held_by_xr: bool = false
var _snap_cooldown: float = 0.0

func _ready() -> void:
	_player = get_tree().get_first_node_in_group("player")
	_flat_camera = get_node_or_null("../DogPlayer/Head/Camera3D") as Camera3D
	_xr_camera = get_node_or_null("../DogPlayer/XROrigin3D/XRCamera3D") as XRCamera3D
	_left_controller = get_node_or_null("../DogPlayer/XROrigin3D/LeftController") as XRController3D
	_right_controller = get_node_or_null("../DogPlayer/XROrigin3D/RightController") as XRController3D
	# Rig stays dormant until XR actually starts, so flat play is untouched.
	if _xr_camera:
		_xr_camera.current = false

	var want_xr := OS.get_cmdline_user_args().has("--xr") \
		or OS.get_cmdline_args().has("--xr") \
		or (auto_start_on_quest and OS.has_feature("android"))
	if not want_xr:
		return # Default: flat-screen play, no headset required.

	openxr_interface = XRServer.find_interface("OpenXR")
	if openxr_interface == null:
		push_warning("OpenXR interface not found; continuing in non-VR mode. " +
			"For Quest, enable the Godot OpenXR Vendors plugin (docs/QUEST-VR.md).")
		return
	if openxr_interface.is_initialized():
		_on_xr_started()
		return
	if openxr_interface.initialize():
		_on_xr_started()
	else:
		push_warning("OpenXR failed to initialise; continuing in non-VR mode.")

func _on_xr_started() -> void:
	xr_active = true
	get_viewport().use_xr = true
	if _xr_camera:
		_xr_camera.current = true
	if _flat_camera:
		_flat_camera.current = false
	# Match physics tick rate to the headset refresh rate when reported
	# (Quest: 72/90/120 Hz depending on model and settings).
	if openxr_interface and openxr_interface.has_method("get_display_refresh_rate"):
		var rate: float = float(openxr_interface.call("get_display_refresh_rate"))
		if rate > 0.0:
			Engine.physics_ticks_per_second = int(round(rate))
	print("Sniff: OpenXR active (optional Quest VR). Flat play still works without a headset.")

## Call this (e.g. from a pause menu) to leave VR and return to flat play.
func stop_xr() -> void:
	if not xr_active:
		return
	xr_active = false
	get_viewport().use_xr = false
	if _xr_camera:
		_xr_camera.current = false
	if _flat_camera:
		_flat_camera.current = true
	_release_xr_actions()
	if openxr_interface and openxr_interface.has_method("uninitialize"):
		openxr_interface.call("uninitialize")

func _process(delta: float) -> void:
	if not xr_active or _player == null:
		return
	_snap_cooldown = maxf(_snap_cooldown - delta, 0.0)

	# Left thumbstick = move the dog (same direction mapping as WASD).
	var sniff_pressed := false
	var sprint_pressed := false
	if _left_controller:
		var stick: Vector2 = _left_controller.get_vector2("primary")
		if stick.length() < 0.15:
			stick = Vector2.ZERO
		# OpenXR primary Y is up-positive; Input.get_vector space is down-positive.
		_player.xr_move = Vector2(stick.x, -stick.y)
		sniff_pressed = _left_controller.get_float("trigger") > 0.5
		sprint_pressed = _left_controller.get_float("grip") > 0.5
	# Right thumbstick X = snap turn (comfort-friendly in VR).
	if _right_controller:
		# Either trigger sniffs, so either hand works.
		sniff_pressed = sniff_pressed or _right_controller.get_float("trigger") > 0.5
		if _snap_cooldown <= 0.0:
			var turn: float = _right_controller.get_vector2("primary").x
			if absf(turn) > 0.7:
				_player.rotate_y(-signf(turn) * deg_to_rad(30.0))
				_snap_cooldown = 0.35
	# Trigger = sniff harder; grip = sprint.
	_set_action_from_xr("sniff", sniff_pressed, "_sniff_held_by_xr")
	_set_action_from_xr("sprint", sprint_pressed, "_sprint_held_by_xr")

func _set_action_from_xr(action: StringName, pressed: bool, flag_name: StringName) -> void:
	# Drive the existing Input actions so scent/HUD logic is unchanged.
	if pressed and not bool(get(flag_name)):
		Input.action_press(action)
		set(flag_name, true)
	elif not pressed and bool(get(flag_name)):
		Input.action_release(action)
		set(flag_name, false)

func _release_xr_actions() -> void:
	if _sniff_held_by_xr:
		Input.action_release("sniff")
		_sniff_held_by_xr = false
	if _sprint_held_by_xr:
		Input.action_release("sprint")
		_sprint_held_by_xr = false
	if _player:
		_player.xr_move = Vector2.ZERO

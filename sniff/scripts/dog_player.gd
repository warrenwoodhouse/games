extends CharacterBody3D
## Dog player controller. Fully playable WITHOUT VR:
## WASD/arrows + mouse look, gamepad sticks, and touch drag-look +
## on-screen buttons (handled by HUD). In WebXR the headset pose
## drives the camera via XRCamera3D (WebXR in browser, OpenXR native
## on Quest); movement still works the same. No headset required.

@export var walk_speed: float = 6.0
@export var sprint_speed: float = 10.0
@export var turn_speed: float = 2.6
@export var mouse_sensitivity: float = 0.0025
@export var gravity: float = 24.0

var _pitch: float = 0.0
var touch_move: Vector2 = Vector2.ZERO ## set by HUD touch buttons
var xr_move: Vector2 = Vector2.ZERO ## set by OpenXR left thumbstick (optional Quest VR)

@onready var head: Node3D = $Head
@onready var camera: Camera3D = $Head/Camera3D

func _ready() -> void:
	# Mouse capture only on desktop/web click; Esc releases.
	set_process_input(true)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if Input.mouse_mode != Input.MOUSE_MODE_CAPTURED and not DisplayServer.is_touchscreen_available():
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		rotate_y(-event.relative.x * mouse_sensitivity * Settings.mouse_sensitivity)
		_pitch = clamp(_pitch - event.relative.y * mouse_sensitivity * Settings.mouse_sensitivity, deg_to_rad(-60.0), deg_to_rad(60.0))
		head.rotation.x = _pitch
	# Touch drag = look around (non-VR phones/tablets).
	if event is InputEventScreenDrag:
		rotate_y(-event.relative.x * 0.005)
		_pitch = clamp(_pitch - event.relative.y * 0.005, deg_to_rad(-60.0), deg_to_rad(60.0))
		head.rotation.x = _pitch

func _physics_process(delta: float) -> void:
	# Gamepad right-stick look.
	var look := Vector2(
		Input.get_joy_axis(0, JOY_AXIS_RIGHT_X),
		Input.get_joy_axis(0, JOY_AXIS_RIGHT_Y))
	if look.length() > 0.15:
		rotate_y(-look.x * turn_speed * delta)
		_pitch = clamp(_pitch - look.y * turn_speed * delta, deg_to_rad(-60.0), deg_to_rad(60.0))
		head.rotation.x = _pitch

	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	if touch_move.length() > 0.05:
		input_dir = touch_move
	if xr_move.length() > 0.05:
		input_dir = xr_move
	var speed := sprint_speed if Input.is_action_pressed("sprint") else walk_speed
	var direction := (transform.basis * Vector3(input_dir.x, 0.0, input_dir.y))
	direction.y = 0.0
	direction = direction.normalized() if direction.length() > 0.01 else Vector3.ZERO

	velocity.x = direction.x * speed
	velocity.z = direction.z * speed
	if not is_on_floor():
		velocity.y -= gravity * delta
	else:
		velocity.y = -0.5
	move_and_slide()

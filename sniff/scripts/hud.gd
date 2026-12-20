extends CanvasLayer
## HUD: sniff meter, score, message, touch controls, Enter VR button.
## Everything here works without a headset; Enter VR only appears
## when WebXR reports immersive-vr support.

@onready var meter: ProgressBar = $SniffMeter
@onready var score_label: Label = $ScoreLabel
@onready var message_label: Label = $MessageLabel
@onready var enter_vr_button: Button = $EnterVRButton

var player: Node

func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")
	var scent := get_tree().get_first_node_in_group("scent_system")
	if scent:
		scent.score_changed.connect(_on_score_changed)
		scent.scent_strength_changed.connect(_on_strength_changed)
		scent.target_discovered.connect(_on_discovered)
	enter_vr_button.visible = false
	message_label.text = "Follow your nose! WASD move, mouse look, hold E to sniff. M = main menu."

func _on_score_changed(score: int, found: int, total: int) -> void:
	score_label.text = "Score %d   Scents found %d/%d" % [score, found, total]
	if total > 0 and found == total:
		message_label.text = "You sniffed out everything. Good dog!"

func _on_strength_changed(strength: float) -> void:
	meter.value = strength * 100.0

func _on_discovered(target_name: String) -> void:
	message_label.text = "Discovered: %s (+100)" % target_name

# Touch buttons call these (non-VR phones/tablets).
func _on_touch_forward_down() -> void:
	if player: player.touch_move = Vector2(0, -1)
func _on_touch_forward_up() -> void:
	if player: player.touch_move = Vector2.ZERO
func _on_touch_left_down() -> void:
	if player: player.touch_move = Vector2(-1, 0)
func _on_touch_left_up() -> void:
	if player: player.touch_move = Vector2.ZERO
func _on_touch_right_down() -> void:
	if player: player.touch_move = Vector2(1, 0)
func _on_touch_right_up() -> void:
	if player: player.touch_move = Vector2.ZERO
func _on_touch_back_down() -> void:
	if player: player.touch_move = Vector2(0, 1)
func _on_touch_back_up() -> void:
	if player: player.touch_move = Vector2.ZERO

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_M:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		get_tree().change_scene_to_file("res://scenes/main_menu.tscn")

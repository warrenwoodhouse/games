extends Node3D
## Scent trail system: hidden scent targets, drifting ribbon points,
## sniff meter strength by distance + wind, discovery + score.
## Works identically in non-VR and WebXR; no headset required.

signal score_changed(score: int, found: int, total: int)
signal scent_strength_changed(strength: float) ## 0..1 for HUD meter
signal target_discovered(target_name: String)

@export var discover_radius: float = 3.0
@export var sniff_range: float = 60.0
@export var wind_direction: Vector3 = Vector3(0.6, 0.0, 0.25) ## scent drifts downwind

var score: int = 0
var targets: Array[Node3D] = []
var discovered: Dictionary = {}
var player: Node3D

func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")
	for child in get_children():
		if child is Node3D and child.has_meta("scent_name"):
			targets.append(child)
	_apply_trail_visibility()
	Settings.settings_changed.connect(_apply_trail_visibility)
	_emit_score()

func _apply_trail_visibility() -> void:
	for target in targets:
		var trail := target.get_node_or_null("TrailParticles") as GPUParticles3D
		if trail:
			trail.visible = Settings.scent_trails_visible

func _process(_delta: float) -> void:
	if player == null:
		return
	var best := 0.0
	for target in targets:
		var tname: String = str(target.get_meta("scent_name"))
		if discovered.has(tname):
			continue
		var to_target: Vector3 = target.global_position - player.global_position
		var dist := to_target.length()
		# Stronger when close and when target is upwind of the dog.
		var wind_bonus := 1.0
		if dist > 0.01:
			var alignment := (-to_target.normalized()).dot(wind_direction.normalized())
			wind_bonus = clamp(1.0 + alignment * 0.35, 0.6, 1.4)
		var strength := clamp((1.0 - dist / sniff_range) * wind_bonus, 0.0, 1.0)
		# Pressing sniff sharpens the reading.
		if Input.is_action_pressed("sniff"):
			strength = clamp(strength * 1.6, 0.0, 1.0)
		best = max(best, strength)
		if dist <= discover_radius:
			_discover(target, tname)
	scent_strength_changed.emit(best)

func _discover(target: Node3D, tname: String) -> void:
	discovered[tname] = true
	score += 100
	# Reveal the hidden prop/marker.
	target.visible = true
	var particles := target.get_node_or_null("RevealParticles") as GPUParticles3D
	if particles:
		particles.emitting = true
	target_discovered.emit(tname)
	_emit_score()

func _emit_score() -> void:
	score_changed.emit(score, discovered.size(), targets.size())

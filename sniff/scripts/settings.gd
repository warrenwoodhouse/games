extends Node
## Sniff settings autoload. Loaded before the main menu, saved to
## user://sniff_settings.cfg, applied in menu and in game.
## Non-VR first; nothing here requires a headset.

signal settings_changed

const SAVE_PATH := "user://sniff_settings.cfg"

var sound_enabled: bool = true
var scent_trails_visible: bool = true
var mouse_sensitivity: float = 1.0 ## multiplier, 0.3 .. 2.5
var quality: int = 1 ## 0 Low, 1 Medium, 2 High

func _ready() -> void:
	load_settings()
	apply_settings()

func load_settings() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(SAVE_PATH) != OK:
		return
	sound_enabled = bool(cfg.get_value("options", "sound_enabled", true))
	scent_trails_visible = bool(cfg.get_value("options", "scent_trails_visible", true))
	mouse_sensitivity = clampf(float(cfg.get_value("options", "mouse_sensitivity", 1.0)), 0.3, 2.5)
	quality = clampi(int(cfg.get_value("options", "quality", 1)), 0, 2)

func save_settings() -> void:
	var cfg := ConfigFile.new()
	cfg.set_value("options", "sound_enabled", sound_enabled)
	cfg.set_value("options", "scent_trails_visible", scent_trails_visible)
	cfg.set_value("options", "mouse_sensitivity", mouse_sensitivity)
	cfg.set_value("options", "quality", quality)
	cfg.save(SAVE_PATH)

func apply_settings() -> void:
	var master := AudioServer.get_bus_index("Master")
	if master >= 0:
		AudioServer.set_bus_mute(master, not sound_enabled)
	# Quality: 3D render scale (keeps phones/Cardboard smooth on Low).
	var scales := [0.75, 1.0, 1.25]
	get_tree().root.scaling_3d_scale = scales[quality]
	settings_changed.emit()

func update_and_save() -> void:
	apply_settings()
	save_settings()

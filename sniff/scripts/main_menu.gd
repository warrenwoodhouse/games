extends Control
## Sniff splash / main menu. Logo centred, Play and Options below.
## Fully usable without VR: mouse, touch, keyboard and gamepad.
## Options are stored by the Settings autoload.

@onready var menu_box: VBoxContainer = $Center/MenuBox
@onready var options_panel: PanelContainer = $OptionsPanel
@onready var play_button: Button = $Center/MenuBox/PlayButton
@onready var options_button: Button = $Center/MenuBox/OptionsButton
@onready var sound_check: CheckBox = $OptionsPanel/OptionsBox/SoundCheck
@onready var trails_check: CheckBox = $OptionsPanel/OptionsBox/TrailsCheck
@onready var sensitivity_slider: HSlider = $OptionsPanel/OptionsBox/SensitivityRow/SensitivitySlider
@onready var sensitivity_value: Label = $OptionsPanel/OptionsBox/SensitivityRow/SensitivityValue
@onready var quality_option: OptionButton = $OptionsPanel/OptionsBox/QualityRow/QualityOption
@onready var back_button: Button = $OptionsPanel/OptionsBox/BackButton

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	options_panel.visible = false
	# Load current settings into the controls (without firing saves).
	sound_check.set_pressed_no_signal(Settings.sound_enabled)
	trails_check.set_pressed_no_signal(Settings.scent_trails_visible)
	sensitivity_slider.set_value_no_signal(Settings.mouse_sensitivity)
	quality_option.select(Settings.quality)
	_update_sensitivity_label()
	play_button.pressed.connect(_on_play_pressed)
	options_button.pressed.connect(_on_options_pressed)
	back_button.pressed.connect(_on_back_pressed)
	sound_check.toggled.connect(_on_sound_toggled)
	trails_check.toggled.connect(_on_trails_toggled)
	sensitivity_slider.value_changed.connect(_on_sensitivity_changed)
	quality_option.item_selected.connect(_on_quality_selected)
	play_button.grab_focus()

func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")

func _on_options_pressed() -> void:
	menu_box.visible = false
	options_panel.visible = true
	back_button.grab_focus()

func _on_back_pressed() -> void:
	options_panel.visible = false
	menu_box.visible = true
	options_button.grab_focus()

func _on_sound_toggled(enabled: bool) -> void:
	Settings.sound_enabled = enabled
	Settings.update_and_save()

func _on_trails_toggled(enabled: bool) -> void:
	Settings.scent_trails_visible = enabled
	Settings.update_and_save()

func _on_sensitivity_changed(value: float) -> void:
	Settings.mouse_sensitivity = value
	_update_sensitivity_label()
	Settings.update_and_save()

func _on_quality_selected(index: int) -> void:
	Settings.quality = index
	Settings.update_and_save()

func _update_sensitivity_label() -> void:
	sensitivity_value.text = "%.1fx" % Settings.mouse_sensitivity

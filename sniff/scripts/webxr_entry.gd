extends Node
## OPTIONAL WebXR / Google Cardboard entry.
## The game is fully playable without VR. This script only shows an
## "Enter VR" button when the browser reports immersive-vr support
## (WebXR requires HTTPS). Non-VR fallback = do nothing, keep playing.

var webxr_interface: XRInterface
var vr_supported: bool = false

@onready var enter_vr_button: Button = $"../HUD/EnterVRButton"

func _ready() -> void:
	webxr_interface = XRServer.find_interface("WebXR")
	if webxr_interface == null:
		return # Desktop/native build: no WebXR, game still plays normally.
	webxr_interface.session_supported.connect(_on_session_supported)
	webxr_interface.session_started.connect(_on_session_started)
	webxr_interface.session_ended.connect(_on_session_ended)
	webxr_interface.is_session_supported("immersive-vr")

func _on_session_supported(session_mode: String, supported: bool) -> void:
	if session_mode == "immersive-vr":
		vr_supported = supported
		enter_vr_button.visible = supported
		if supported and not enter_vr_button.pressed.is_connected(_on_enter_vr_pressed):
			enter_vr_button.pressed.connect(_on_enter_vr_pressed)

func _on_enter_vr_pressed() -> void:
	if not vr_supported:
		return
	webxr_interface.session_mode = "immersive-vr"
	webxr_interface.requested_reference_space_types = "bounded-floor, local-floor, local"
	webxr_interface.required_features = "local-floor"
	webxr_interface.optional_features = "bounded-floor"
	if not webxr_interface.initialize():
		push_warning("WebXR failed to initialise; continuing in non-VR mode.")

func _on_session_started() -> void:
	get_viewport().use_xr = true
	enter_vr_button.visible = false

func _on_session_ended() -> void:
	get_viewport().use_xr = false
	enter_vr_button.visible = vr_supported

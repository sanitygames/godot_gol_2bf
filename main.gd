extends Node2D

const WINDOW_RESOLUTION := Vector2(1152, 648)
const ZOOM_DELTA := 0.05

var multiplier := 2.0
var zoom_fac := 0.0
var is_erase := false
var is_on_ui := false
var update_interval := 0.1
var time := 0.0

@onready var gol := $GOL
@onready var camera := $Camera2D
@onready var world_environment := $WorldEnvironment


func _ready() -> void:
	gol.reset(WINDOW_RESOLUTION * multiplier)


func _process(delta: float) -> void:
	var draw_flag = 0

	if !is_on_ui:
		if Input.is_action_just_pressed("mw_up"):
			_camera_zoom(ZOOM_DELTA)
		elif Input.is_action_just_pressed("mw_down"):
			_camera_zoom(-ZOOM_DELTA)
		else:
			camera.position = camera.get_screen_center_position()

		if Input.is_action_pressed("click_left"):
			draw_flag = 2 if is_erase else 1

	time += delta
	if time < update_interval:
		return
	time = 0.0

	var draw_pos = get_global_mouse_position() * multiplier
	var draw_radius = 150.0 / camera.zoom.x

	gol.update(draw_flag, draw_pos, draw_radius)


func _camera_zoom(v: float) -> void:
	var prev_mouse_pos = get_global_mouse_position()
	zoom_fac = clamp(zoom_fac + v, 0.0, 2.0)
	camera.zoom = Vector2.ONE * 10.0 ** zoom_fac
	var after_mouse_pos = get_global_mouse_position()
	camera.position += (prev_mouse_pos - after_mouse_pos)


func _on_ui_nearest_button_toggled(toggled_on: bool) -> void:
	gol.texture_filter = TEXTURE_FILTER_NEAREST if toggled_on else TEXTURE_FILTER_PARENT_NODE


func _on_ui_blur_button_toggled(toggled_on: bool) -> void:
	world_environment.environment.glow_enabled = toggled_on


func _on_ui_delay_slider_value_changed(value: float) -> void:
	update_interval = value


func _on_ui_eraser_button_toggled(toggled_on: bool) -> void:
	is_erase = toggled_on


func _on_ui_reset_button_pressed() -> void:
	gol.reset(WINDOW_RESOLUTION * multiplier)


func _on_ui_ui_mouse_exited() -> void:
	is_on_ui = true


func _on_ui_ui_mouse_entered() -> void:
	is_on_ui = false

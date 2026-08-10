extends Control

signal mw(v)
signal draw_updated(pos)
signal draw_finished

var is_left_pressed := false


func _ready() -> void:
	$Panel/PanelContainer/HBoxContainer/HSlider.value = inverse_lerp(-3.0, 0.0, -1.0)


func _gui_input(event: InputEvent) -> void:
	if event.is_action_pressed("mw_up"):
		mw.emit(1.0)
	if event.is_action_pressed("mw_down"):
		mw.emit(-1.0)

	if event.is_action_pressed("click_left"):
		is_left_pressed = true

	if event.is_action_released("click_left"):
		is_left_pressed = false
		draw_finished.emit()

	if is_left_pressed:
		if event is InputEventMouseMotion:
			draw_updated.emit(get_global_mouse_position())


func set_delay_time(v: float) -> void:
	$Panel/PanelContainer/HBoxContainer/Label.text = "ディレイ %2.02f" % [v]

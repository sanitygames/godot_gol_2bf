extends Control

signal mw(v)


func _ready() -> void:
	$Panel/PanelContainer/HBoxContainer/HSlider.value = inverse_lerp(-3.0, 0.0, -1.0)


func _gui_input(event: InputEvent) -> void:
	if event.is_action_pressed("mw_up"):
		mw.emit(1.0)
	if event.is_action_pressed("mw_down"):
		mw.emit(-1.0)


func set_delay_time(v: float) -> void:
	$Panel/PanelContainer/HBoxContainer/Label.text = "ディレイ %2.02f" % [v]

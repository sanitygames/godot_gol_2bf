extends CanvasLayer

signal nearest_button_toggled(toggled_on: bool)
signal blur_button_toggled(toggled_on: bool)
signal delay_slider_value_changed(value: float)
signal eraser_button_toggled(toggled_on: bool)
signal reset_button_pressed
signal ui_mouse_entered
signal ui_mouse_exited


func _on_nearest_button_toggled(toggled_on: bool) -> void:
	nearest_button_toggled.emit(toggled_on)


func _on_blur_button_toggled(toggled_on: bool) -> void:
	blur_button_toggled.emit(toggled_on)


func _on_h_slider_value_changed(value: float) -> void:
	$Panel/PanelContainer/HBoxContainer/Label.text = "ディレイ %01.02f" % [value]
	delay_slider_value_changed.emit(value)


func _on_eraser_button_toggled(toggled_on: bool) -> void:
	eraser_button_toggled.emit(toggled_on)


func _on_reset_button_pressed() -> void:
	reset_button_pressed.emit()


func _on_panel_mouse_exited() -> void:
	ui_mouse_entered.emit()


func _on_panel_mouse_entered() -> void:
	ui_mouse_exited.emit()

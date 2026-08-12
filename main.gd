extends Node2D

var zoom_fac := 0.0
var is_erase := false

# func _on_ui_mw(v: float) -> void:
# 	var prev_mouse_pos = get_global_mouse_position()
# 	zoom_fac += v * 0.05
# 	zoom_fac = clamp(zoom_fac, 0.0, 2.0)
# 	if zoom_fac <= 0.2:
# 		$Camera2D.position = $Camera2D.get_screen_center_position()
# 	$Camera2D.zoom = Vector2.ONE * 10.0 ** zoom_fac
# 	var after_mouse_pos = get_global_mouse_position()
# 	$Camera2D.position += (prev_mouse_pos - after_mouse_pos)

# func _on_nearest_button_toggled(b: bool) -> void:
# 	$GOL.texture_filter = TEXTURE_FILTER_NEAREST if b else TEXTURE_FILTER_PARENT_NODE

# func _on_blur_button_toggled(b: bool) -> void:
# 	$WorldEnvironment.environment.glow_enabled = b

# func _on_h_slider_value_changed(v: float) -> void:
# 	$GOL.update_interval = 10.0 ** lerp(-3.0, 0.0, v)
# 	# $CanvasLayer/UI.set_delay_time($GOL.update_interval)

# func _on_reset_button_pressed() -> void:
# 	$GOL.reset()

# func _on_ui_draw_updated(_pos: Vector2) -> void:
# 	$GOL.draw_random(2 if is_erase else 1, get_global_mouse_position(), $Camera2D.zoom.x)

# func _on_ui_draw_finished() -> void:
# 	$GOL.draw_finished()

# func _on_eraser_button_toggled(toggled_on: bool) -> void:
# 	is_erase = toggled_on

extends TextureRect

@export var width: int = 1152 * 2
@export var height: int = 648 * 2
@export var update_interval: float = 0.1  # 更新間隔（秒）

var time: float = 0.0
var ping_pong: bool = true
var gen := 0
var draw_mode := 0
var zoom := 1.0
var draw_pos := Vector2.INF

@onready var viewport_a: SubViewport = $PortA
@onready var viewport_b: SubViewport = $PortB
@onready var rect_a: TextureRect = $PortA/TextureRect
@onready var rect_b: TextureRect = $PortB/TextureRect
@onready var mat_a: ShaderMaterial = $PortA/TextureRect.material
@onready var mat_b: ShaderMaterial = $PortB/TextureRect.material


func _ready() -> void:
	reset()


func _process(delta: float) -> void:
	time += delta
	if time < update_interval:
		return
	time = 0.0

	if ping_pong:
		mat_b.set_shader_parameter("draw_flag", draw_mode)
		mat_b.set_shader_parameter("draw_radius", 100.0 / zoom)
		mat_b.set_shader_parameter("draw_pos", draw_pos * 2.0)
		mat_b.set_shader_parameter("prev_state", viewport_a.get_texture())
		viewport_b.render_target_update_mode = SubViewport.UPDATE_ONCE
		texture = viewport_b.get_texture()
	else:
		mat_a.set_shader_parameter("draw_flag", draw_mode)
		mat_a.set_shader_parameter("draw_radius", 100.0 / zoom)
		mat_a.set_shader_parameter("draw_pos", draw_pos * 2.0)
		mat_a.set_shader_parameter("prev_state", viewport_b.get_texture())
		viewport_a.render_target_update_mode = SubViewport.UPDATE_ONCE
		texture = viewport_a.get_texture()

	ping_pong = !ping_pong
	gen += 1


func reset() -> void:
	time = 0.0
	gen = 0
	ping_pong = true

	var img = Image.create(width, height, false, Image.FORMAT_RGBA8)
	for y in range(height):
		for x in range(width):
			img.set_pixel(x, y, Color.WHITE if randf() < 0.2 else Color.TRANSPARENT)

	var init_tex = ImageTexture.create_from_image(img)

	mat_a.set_shader_parameter("prev_state", init_tex)
	viewport_a.render_target_update_mode = SubViewport.UPDATE_ONCE

	texture = viewport_a.get_texture()

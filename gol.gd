extends TextureRect

@export var width: int = 1152 * 2
@export var height: int = 648 * 2
@export var update_interval: float = 0.0005  # 更新間隔（秒）

var time_passed: float = 0.0
var ping_pong: bool = true

@onready var viewport_a: SubViewport = $VA
@onready var viewport_b: SubViewport = $VB
@onready var rect_a: TextureRect = $VA/TextureRect
@onready var rect_b: TextureRect = $VB/TextureRect
@onready var mat_a: ShaderMaterial
@onready var mat_b: ShaderMaterial


func _ready() -> void:
	mat_a = rect_a.material
	mat_b = rect_b.material
	# texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST

	# var gol_shader = load("res://gol.gdshader")
	# mat_a = ShaderMaterial.new()
	# mat_a.shader = gol_shader
	# mat_b = ShaderMaterial.new()
	# mat_b.shader = gol_shader

	# # --- 1. SubViewport A の作成 ---
	# viewport_a = SubViewport.new()
	# viewport_a.size = Vector2i(width, height)
	# viewport_a.render_target_update_mode = SubViewport.UPDATE_ONCE
	# add_child(viewport_a)

	# rect_a = ColorRect.new()
	# rect_a.custom_minimum_size = Vector2(width, height)
	# rect_a.material = mat_a
	# viewport_a.add_child(rect_a)

	# # --- 2. SubViewport B の作成 ---
	# viewport_b = SubViewport.new()
	# viewport_b.size = Vector2i(width, height)
	# viewport_b.render_target_update_mode = SubViewport.UPDATE_ONCE
	# add_child(viewport_b)

	# rect_b = ColorRect.new()
	# rect_b.custom_minimum_size = Vector2(width, height)
	# rect_b.material = mat_b
	# viewport_b.add_child(rect_b)

	# --- 3. 初期盤面 (ランダムノイズ) の生成 ---
	var img = Image.create(width, height, false, Image.FORMAT_RGBA8)
	for y in range(height):
		for x in range(width):
			var alive = randf() < 0.2
			img.set_pixel(x, y, Color(1.0, 1.0, 1.0, 1.0) if alive else Color(0.0, 0.0, 0.0, 0.0))

	var init_tex = ImageTexture.create_from_image(img)

	# 初期描画用: A は初期画像を参照してスタート
	mat_a.set_shader_parameter("prev_state", init_tex)
	mat_b.set_shader_parameter("prev_state", viewport_a.get_texture())

	# 画面に Viewport A のテクスチャを割り当て
	texture = viewport_a.get_texture()


func _process(delta: float) -> void:
	time_passed += delta
	if time_passed < update_interval:
		return
	time_passed = 0.0

	if ping_pong:
		# B を更新する (A の結果を読み込む)
		mat_b.set_shader_parameter("prev_state", viewport_a.get_texture())
		viewport_b.render_target_update_mode = SubViewport.UPDATE_ONCE
		texture = viewport_b.get_texture()
	else:
		# A を更新する (B の結果を読み込む)
		mat_a.set_shader_parameter("prev_state", viewport_b.get_texture())
		viewport_a.render_target_update_mode = SubViewport.UPDATE_ONCE
		texture = viewport_a.get_texture()

	ping_pong = !ping_pong

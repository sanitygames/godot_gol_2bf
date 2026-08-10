shader_type canvas_item;

uniform sampler2D prev_state : filter_nearest, repeat_enable;

// マウス描画用パラメータ
uniform vec2 draw_pos = vec2(-1000.0, -1000.0); // 描画位置（ピクセル座標）
uniform float draw_radius = 10.0;                // 描画半径（ピクセル）
uniform int draw_flag = 0;                      // 0:なし, 1:ペン(白), 2:消しゴム(黒)

void fragment() {
    vec2 tex_size = vec2(textureSize(prev_state, 0));
    vec2 pixel_pos = UV * tex_size;

    // マウスのブラシ範囲内かどうかの判定
    float dist = distance(pixel_pos, draw_pos);
    bool is_inside_brush = (draw_flag != 0) && (dist <= draw_radius);

    if (is_inside_brush) {
        // --- 1. マウス描画処理 ---
        if (draw_flag == 1) {
	  COLOR = vec4(UV.x, UV.y, 1.0, sin(draw_radius * 10000.0 * dot(UV,vec2(sin(TIME))))); // セル配置（白）ME
        } else if (draw_flag == 2) {
            COLOR = vec4(UV.x, UV.y, 1.0, 0.0); // セル消去（黒）
        }
    } else {
        // --- 2. 通常のライフゲーム更新ルール ---
        vec2 pixel_size = 1.0 / tex_size;
        float current_cell = texture(prev_state, UV).a;
        int is_alive = (current_cell > 0.5) ? 1 : 0;

        int neighbors = 0;
        for (int x = -1; x <= 1; x++) {
            for (int y = -1; y <= 1; y++) {
                if (x == 0 && y == 0) continue;
                vec2 offset = vec2(float(x), float(y)) * pixel_size;
                if (texture(prev_state, UV + offset).a > 0.5) {
                    neighbors++;
                }
            }
        }

        float next_cell = 0.0;
        if (is_alive == 1) {
            if (neighbors == 2 || neighbors == 3) next_cell = 1.0;
        } else {
            if (neighbors == 3) next_cell = 1.0;
        }

        COLOR = vec4(UV.x, UV.y, 1.0, next_cell);
    }
}

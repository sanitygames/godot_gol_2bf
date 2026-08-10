shader_type canvas_item;

// 前フレームの画面テクスチャ (ドット感を維持するため filter_nearest、ループ処理のため repeat_enable)
uniform sampler2D prev_state : filter_nearest, repeat_enable;

void fragment() {
    // テクスチャの解像度と 1 ピクセルあたりの UV サイズを取得
    vec2 tex_size = vec2(textureSize(prev_state, 0));
    vec2 pixel_size = 1.0 / tex_size;

    // 現在のセルの状態 (R チャンネルが 0.5 以上なら生存)
    float current_cell = texture(prev_state, UV).a;
    int is_alive = (current_cell > 0.5) ? 1 : 0;

    // 周囲 8 マスの生存セル数をカウント
    int neighbors = 0;
    for (int x = -1; x <= 1; x++) {
        for (int y = -1; y <= 1; y++) {
            if (x == 0 && y == 0) continue;
            
            vec2 offset = vec2(float(x), float(y)) * pixel_size;
            // repeat_enable により、端を超えると自動的に反対側（トーラス構造）を参照します
            float n = texture(prev_state, UV + offset).a;
            if (n > 0.5) {
                neighbors++;
            }
        }
    }

    // ライフゲームのルール適用
    float next_cell = 0.0;
    if (is_alive == 1) {
        if (neighbors == 2 || neighbors == 3) {
            next_cell = 1.0; // 生存
        }
    } else {
        if (neighbors == 3) {
            next_cell = 1.0; // 誕生
        }
    }

    // 次世代の色を出力 (生存: 白, 死滅: 黒)
    COLOR = vec4(vec3(UV.x, UV.y, 1.0), next_cell);
}

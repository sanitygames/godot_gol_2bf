shader_type canvas_item;

uniform sampler2D prev_state : filter_nearest, repeat_enable;
uniform vec2 draw_pos = vec2(-1000.0, -1000.0);
uniform float draw_radius = 10.0;              
uniform int draw_flag = 0;                      

void fragment() {
    vec2 tex_size = vec2(textureSize(prev_state, 0));
    vec2 pixel_pos = UV * tex_size;

    float dist = distance(pixel_pos, draw_pos);
    if ((draw_flag != 0) && (distance(pixel_pos, draw_pos) <= draw_radius)) {

      float alpha = (draw_flag == 1) ? step(abs(sin(draw_radius * 10000.0 * dot(UV, vec2(sin(TIME))))), 0.4) : 0.0;
      COLOR = vec4(UV.x, UV.y, 1.0, alpha);

    } else {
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

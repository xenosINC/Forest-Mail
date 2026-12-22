shader_type canvas_item;

uniform float speed_x : hint_range(-2.0, 2.0) = 0.5;
uniform float speed_y : hint_range(-2.0, 2.0) = 0.0;

void fragment() {
    // Смещаем UV координаты циклически
    vec2 uv = UV;
    uv.x += TIME * speed_x;
    uv.y += TIME * speed_y;
    
    // Зацикливаем координаты
    uv = fract(uv);
    
    // Берем текстуру с новыми координатами
    COLOR = texture(TEXTURE, uv);
}
shader_type canvas_item;

uniform float wind_strength : hint_range(0.0, 0.15) = 0.04;
uniform float wind_speed : hint_range(0.0, 5.0) = 2.5;
uniform float wave_density : hint_range(1.0, 20.0) = 8.0;
uniform float bend_curve : hint_range(0.2, 3.0) = 1.5;

void fragment() {
    vec2 uv = UV;
    
    // 1. ИНВЕРТИРУЕМ Y: теперь 0.0 это низ (корни), 1.0 это верх (крона)
    // В стандартной UV-сетке (0,0) — верхний левый угол. (1,1) — нижний правый.
    // Поэтому нам нужно перевернуть ось для расчётов.
    float height_factor = pow(1.0 - uv.y, bend_curve);
    
    // 2. Генерация волны
    // Используем оригинальный uv.y для сдвига фазы волны, чтобы макушка и низ шевелились по-разному
    float wave = sin(TIME * wind_speed + uv.y * wave_density) * wind_strength;
    
    // 3. Применяем смещение по X
    // Когда uv.y близок к 1.0 (низ), (1.0 - uv.y) близок к 0.0 -> смещения нет
    uv.x += wave * height_factor;
    
    // 4. Вывод текстуры с защитой границ
    vec4 tex_color = texture(TEXTURE, uv);
    vec2 in_bounds = step(vec2(0.0), uv) * step(uv, vec2(1.0));
    
    COLOR = tex_color;
    COLOR.a *= in_bounds.x * in_bounds.y;
}

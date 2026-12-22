shader_type canvas_item;

uniform float intensity : hint_range(0.0, 1.0) = 0.4;
uniform float softness : hint_range(0.0, 2.0) = 0.5;

void fragment() {
	// Расстояние от центра
	vec2 center = UV - 0.5;
	float dist = length(center);
	
	// Виньетка: 0 в центре, 1 по краям
	float vignette = smoothstep(0.3, softness, dist);
	
	// Рисуем чёрный с прозрачностью по краям
	COLOR = vec4(0.0, 0.0, 0.0, vignette * intensity);
}
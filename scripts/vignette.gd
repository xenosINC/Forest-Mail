extends CanvasLayer

@onready var rect := $VignetteRect

func _ready():
	layer = 35
	rect.texture = preload("res://assets/textures/Lens.webp")
	rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	rect.stretch_mode = TextureRect.STRETCH_SCALE
	
	var shader_code = """
	shader_type canvas_item;
	uniform float darkness : hint_range(0.0, 1.0) = 0.3;
	void fragment() {
		vec4 tex = texture(TEXTURE, UV);
		tex.rgb *= (1.0 - darkness);
		tex.a = clamp(tex.a * 1.5, 0.0, 1.0);
		COLOR = tex;
	}
	"""
	var shader = Shader.new()
	shader.code = shader_code
	var mat = ShaderMaterial.new()
	mat.shader = shader
	mat.set_shader_parameter("darkness", 0.3)
	rect.material = mat
	
	_update_size()
	get_tree().root.size_changed.connect(_update_size)

func _update_size():
	rect.position = Vector2.ZERO
	rect.set_deferred("size", get_viewport().get_visible_rect().size)

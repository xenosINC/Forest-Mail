extends Node2D

@export var scroll_speed: float = 100.0

@onready var sprite1 = $Sky
@onready var sprite2 = $Sky2

var texture_width: float
var scroll_offset: float = 0.0


func _ready():
	texture_width = sprite1.texture.get_width()
	# Сохраняем исходные Y координаты
	var original_y = sprite1.position.y
	
	# Устанавливаем правильные X координаты
	sprite1.position = Vector2(0, original_y)
	sprite2.position = Vector2(texture_width, original_y)

func _process(delta):
	scroll_offset += scroll_speed * delta
	scroll_offset = fmod(scroll_offset, texture_width)
	
	var original_y = sprite1.position.y
	sprite1.position.x = -scroll_offset
	sprite2.position.x = -scroll_offset + texture_width
	
	# Восстанавливаем Y позиции (на случай, если их кто-то меняет)
	sprite1.position.y = original_y
	sprite2.position.y = original_y

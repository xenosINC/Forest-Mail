extends TextureRect

@export var scroll_speed: float = 30.0
@onready var mirror: TextureRect = $"../CloudsMirror" 

var _screen_width: float

func _ready():

	position = Vector2(0, -400)  
	stretch_mode = TextureRect.STRETCH_SCALE
	
	# зеркальный дубликат
	mirror.texture = texture
	mirror.stretch_mode = TextureRect.STRETCH_SCALE
	mirror.scale.x = -1.0
	mirror.position = Vector2(_screen_width, -400)
	
	
func _process(delta: float):
	# оба спрайта влево
	position.x -= scroll_speed * delta
	mirror.position.x -= scroll_speed * delta
	
	# цикл спрайтов
	if position.x <= -_screen_width:
		position.x = mirror.position.x + _screen_width
	
	# когда зеркальный цикл уходит за экран
	if mirror.position.x <= -_screen_width:
		mirror.position.x = position.x + _screen_width

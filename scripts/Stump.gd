extends Area2D
class_name Stump

enum Animal { BOAR, FOX, OWL, BEAR, BEAVER, RABBIT, MOLE, WOLF, WOODPECKER }

signal letter_delivered(correct: bool)

@export var recipient_name: String = ""
@export var animal_type: Animal

@onready var label: Label = $Label
@onready var highlight: Sprite2D = $HighlightSprite
@onready var stump_sprite: Sprite2D = $StumpSprite


var is_hovering: bool = false
var owner_name: String = ""
var stump_textures: Dictionary = {
	"Кабан": preload("res://assets/textures/Stump/boar_stump.webp"),
	"Лиса": preload("res://assets/textures/Stump/fox_stump.webp"),
	"Сова": preload("res://assets/textures/Stump/owl_stump.webp"),
	"Медведь": preload("res://assets/textures/Stump/stump_bears.webp"),
	"Бобр": preload("res://assets/textures/Stump/stump_beavers.webp"),
	"Заяц": preload("res://assets/textures/Stump/stump_hares.webp"),
	"Крот": preload("res://assets/textures/Stump/stump_moles.webp"),
	"Волк": preload("res://assets/textures/Stump/stump_wolves.webp"),
	"Дятел": preload("res://assets/textures/Stump/stump_woodpeckers.webp")
}


func _ready() -> void:
	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)
	add_to_group("stumps")

func setup(recipient: String, textures: Dictionary = {}) -> void:
	
	recipient_name = recipient

	_update_sprite()
	
	if textures.has("stump") and textures["stump"] != null:
		stump_sprite.texture = textures["stump"]
		
	elif stump_textures.has(recipient_name):
		# запасной вариант из предзагруженных
		stump_sprite.texture = stump_textures[recipient_name]
	else:
		pass  
		

func get_owner_name() -> String:
	return owner_name
	
func _update_sprite() -> void:
	if stump_textures.has(recipient_name):
		stump_sprite.texture = stump_textures[recipient_name]

func _on_mouse_entered() -> void:
	is_hovering = true
	if highlight:
		highlight.visible = true
	modulate = Color(1.1, 1.1, 0.9)

func _on_mouse_exited() -> void:
	is_hovering = false
	if highlight:
		highlight.visible = false
	modulate = Color.WHITE

func check_letter_match(letter: Letter) -> bool:
	var letter_recipient = letter.animal_names[letter.recipient as int]
	
	
	if letter.current_letter_id != "":
		var letter_data = _find_letter_by_id(letter.current_letter_id)
		if letter_data.get("recipient", "") == "???":
			
			return true
	
	# обычная проверка
	return letter_recipient == recipient_name

func _find_letter_by_id(letter_id: String) -> Dictionary:
	# поиск во всех базах
	for letter in LetterData.LETTERS_DATABASE:
		if letter.get("id", "") == letter_id:
			return letter
	for letter in LetterData.LETTERS_TUTORIAL:
		if letter.get("id", "") == letter_id:
			return letter
	for story_id in LetterData.LETTERS_STORY:
		for letter in LetterData.LETTERS_STORY[story_id]:
			if letter.get("id", "") == letter_id:
				return letter
	return {}
	
func receive_letter(letter: Letter) -> bool:
	var is_correct = check_letter_match(letter)
	
	if is_correct:
		_handle_correct()
	else:
		_handle_incorrect()
	
	return is_correct

func _handle_correct():
	# правильная доставка

	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1.1, 1.1), 0.1)
	tween.tween_property(self, "scale", Vector2(1.0, 1.0), 0.2)

func _handle_incorrect():
	# неправильная доставка

	var tween = create_tween()
	var original_pos = position
	tween.tween_property(self, "position:x", original_pos.x - 5, 0.05)
	tween.tween_property(self, "position:x", original_pos.x + 5, 0.05)
	tween.tween_property(self, "position:x", original_pos.x - 5, 0.05)
	tween.tween_property(self, "position:x", original_pos.x + 5, 0.05)
	tween.tween_property(self, "position:x", original_pos.x, 0.05)
	
func _flash_success() -> void:
	var tween := create_tween()
	tween.tween_property(self, "modulate", Color.GREEN, 0.1)
	tween.tween_property(self, "modulate", Color.WHITE, 0.2)

func _flash_error() -> void:
	var tween := create_tween()
	tween.tween_property(self, "modulate", Color.RED, 0.1)
	tween.tween_property(self, "modulate", Color.WHITE, 0.2)

func set_animal(animal: Animal):
	animal_type = animal


func _on_area_entered(area: Area2D):
	if area is Letter:
		var letter: Letter = area
		var is_correct = (letter.recipient == animal_type)
		letter_delivered.emit(is_correct)
		
		if is_correct:
			# анимация успешной доставки
			accept_letter(letter)
		else:
			# анимация ошибки
			reject_letter(letter)

func accept_letter(letter: Letter):
	var tween = create_tween()
	tween.tween_property(letter, "modulate:a", 0.0, 0.3)
	tween.tween_callback(letter.queue_free)

func reject_letter(letter: Letter):
	# письмо отскакивает обратно
	var tween = create_tween()
	tween.tween_property(letter, "position", letter.table_position, 0.3)

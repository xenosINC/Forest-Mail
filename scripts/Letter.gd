extends Area2D
class_name Letter

signal picked_up(letter: Letter)
signal dropped(letter: Letter)


const LetterDataClass = preload("res://scripts/letter_data.gd")
const SOUND_OPEN = preload("res://assets/sounds/takeTheLetter2.ogg")


enum LetterState { ON_SHELF, ON_TABLE, OPENED }
enum Animal { BOAR, FOX, OWL, BEAR, BEAVER, RABBIT, MOLE, WOLF, WOODPECKER, UNKNOWN }

#ТЕКСТУРЫ
@export var envelope_simple: Texture2D    
@export var envelope_detailed: Texture2D   
@export var envelope_opened: Texture2D    

@export var envelope_opened_short: Texture2D   # короткое письмо
@export var envelope_opened_medium: Texture2D  # среднее письмо
@export var envelope_opened_long: Texture2D    # длинное письмо

@onready var stamp_simple: Sprite2D = $StampSimple     # тёмный кружок
@onready var stamp_detailed: Sprite2D = $StampDetail   

@onready var letter_text_label: RichTextLabel = $LetterText


# ДАННЫЕ ПИСЬМА 
@export var sender: Animal = Animal.BOAR:
	set(value):
		sender = value
		update_stamp_texture()
		update_letter_content()
	get:
		return sender       
		
@export var recipient: Animal = Animal.FOX: # кому адресовано
	set(value):
		recipient = value
		update_letter_content()  #
		update_debug_label()
	   
@export_multiline var letter_content: String = ""  # текст письма
# массив имён животных для конвертации enum -> строка
var animal_names = ["Кабан", "Лиса", "Сова", "Медведь", "Бобр", "Заяц", "Крот", "Волк", "Дятел", "???"]
var current_letter_id: String = ""

#  ПОЗИЦИИ
var shelf_position: Vector2     
var table_position: Vector2 = Vector2(612, 506): #центр стола
	set(value):
		table_position = value
		reading_position = value + Vector2(0, -170)  # автоматичесское обновление reading_position
var reading_position: Vector2 = Vector2(612, 334) 

#СОСТОЯНИЕ
var current_state: LetterState = LetterState.ON_SHELF


var is_dragging: bool = false
var is_hovered: bool = false
var drag_offset: Vector2 = Vector2.ZERO
var current_letter_data: Dictionary = {}  
var is_from_set: bool = false  

# для различения клика и перетаскивания 
var mouse_pressed: bool = false
var mouse_press_position: Vector2 = Vector2.ZERO
var drag_threshold: float = 10.0  # пикселей движения для начала перетаскивания

var table_slot_index: int = -1 
var table_manager: Node 

var base_z_index: int = 40


# словарь текстур штампов
var stamp_textures: Array[Texture2D] = [
	preload("res://assets/textures/Stamps/boar_stamp.png"),    # 0 кабан
	preload("res://assets/textures/Stamps/fox_stamp.webp"),     # 1 лиса
	preload("res://assets/textures/Stamps/owl_stamp.webp"),     # 2 сова
	preload("res://assets/textures/Stamps/bear_stamp.png"),    # 3 медведь
	preload("res://assets/textures/Stamps/beaver_stamp.png"),  # 4 бобр
	preload("res://assets/textures/Stamps/hare_stamp.webp"),    # 5 заяц
	preload("res://assets/textures/Stamps/mole_stamp.webp"),    # 6 крот
	preload("res://assets/textures/Stamps/wolv_stamp.webp"),    # 7 волк
	preload("res://assets/textures/Stamps/woodpecker_stump.webp") # 8 дятел
]

# ПОДСВЕТКА
@export var highlight_color: Color = Color(1.3, 1.3, 1.0, 1.0)  # Лёгкое свечение
@export var normal_color: Color = Color(1.0, 1.0, 1.0, 1.0)

#НОДЫ 
@onready var envelope_sprite: Sprite2D = $EnvelopeSprite
@onready var letter_text: RichTextLabel = $LetterText

const HINT_COLOR := "#70452F"


# СИГНАЛЫ 
signal state_changed(letter, new_state)


var debug_label: Label


func _ready() -> void:
	
	add_to_group("letters")
	shelf_position = position
	_apply_state_visuals()
	# для подсветки
	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)
	
	if sender == Animal.BOAR:  
		randomize_sender()
	else:
		update_stamp_texture()

	stamp_simple.visible = true
	stamp_detailed.visible = false
	
	
	if not letter_text_label:
		push_error("Не могу найти letter_text_label! Проверьте путь к узлу")




func _process(_delta: float):
	if mouse_pressed and current_state == LetterState.ON_TABLE and not is_dragging:
		var distance = get_global_mouse_position().distance_to(mouse_press_position)
		if distance > drag_threshold:
			_start_dragging()
	
	if is_dragging:
		# следование за мышкой
		global_position = get_global_mouse_position() + drag_offset
		
			
func _input(event: InputEvent):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if not event.pressed and mouse_pressed:
			_on_mouse_released()

func update_stamp_texture() -> void:
	if not stamp_detailed:
		push_error("stamp_detailed не найден!")
		return
	
	var sender_index = sender as int
	if sender_index >= 0 and sender_index < stamp_textures.size():
		stamp_detailed.texture = stamp_textures[sender_index]
	elif sender_index == 9:  # UNKNOWN
		stamp_detailed.texture = stamp_textures[0]  # Заглушка
	else:
		push_error("Индекс sender вне диапазона: " + str(sender_index))
		
		
func randomize_sender() -> void:
	var random_animal = randi() % Animal.size()  # случайное животное
	sender = random_animal as Animal  # это автоматически вызовет update_stamp_texture()


func update_letter_content() -> void:
	var sender_name = animal_names[sender as int]
	var recipient_name = animal_names[recipient as int]
	
	# поиск письма в базе
	current_letter_data = LetterData.find_letter(sender_name, recipient_name)
	
	if current_letter_data.is_empty() or not current_letter_data.has("text"):
		# не показывает текст если письмо не найдено
		if letter_text_label:
			letter_text_label.text = ""
		return
	
	if letter_text_label:
		_display_letter_text(str(current_letter_data["text"]))
		letter_text_label.visible = (current_state == LetterState.OPENED)

# ПОДСВЕТКА ПРИ НАВЕДЕНИИ

func _on_mouse_entered():
	is_hovered = true
	_apply_highlight()


func _on_mouse_exited():
	is_hovered = false
	_remove_highlight()

func setup_table_manager(manager: Node):
	table_manager = manager
	
func _apply_highlight():
	if is_dragging:
		return
	
	z_index = 100
	
	
	var tween = create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.set_trans(Tween.TRANS_CUBIC)
	
	var target_scale = _get_base_scale() * 1.05
	tween.tween_property(self, "scale", target_scale, 0.1)
	tween.parallel().tween_property(envelope_sprite, "modulate", highlight_color, 0.1)
	
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)
		
func _remove_highlight():
	match current_state:
		LetterState.ON_SHELF:
			z_index = 80
		LetterState.ON_TABLE:
			z_index = 50
		LetterState.OPENED:
			z_index = 55
			
	var tween = create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.set_trans(Tween.TRANS_CUBIC)
	
	var target_scale = _get_base_scale()
	tween.tween_property(self, "scale", target_scale, 0.1)
	tween.parallel().tween_property(envelope_sprite, "modulate", normal_color, 0.1)
	
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
		
		
func _get_base_scale() -> Vector2:
	# возвращает базовый размер для текущего состояния
	match current_state:
		LetterState.ON_SHELF:
			return Vector2(1.0, 1.0)
		LetterState.ON_TABLE:
			return Vector2(1.2, 1.2)
		LetterState.OPENED:
			return Vector2(1.8, 1.8)
	return Vector2(1.0, 1.0)
	
func _show_close_hint():
	# поках подсказки
	var tween = create_tween()
	tween.tween_property(envelope_sprite, "modulate", Color(1.0, 0.9, 0.8, 1.0), 0.1)

func _hide_close_hint():
	pass


func _apply_state_visuals():
	# визуалы для текущего состояния
	match current_state:
		LetterState.ON_SHELF:
			envelope_sprite.texture = envelope_simple
			show_simple_stamp()
			letter_text.visible = false
			z_index = 80
			
		LetterState.ON_TABLE:
			envelope_sprite.texture = envelope_detailed
			show_detailed_stamp()
			letter_text.visible = false
			z_index = base_z_index
			
		LetterState.OPENED:
			# спрайь по длине текста
			envelope_sprite.texture = _get_opened_texture()
			_display_letter_text(letter_content)
			letter_text.visible = true
			z_index = base_z_index


func _get_opened_texture() -> Texture2D:
	# выборка спрайта по длине текста
	if not current_letter_data.has("text"):
		return envelope_opened_medium  
	
	var text_length = current_letter_data["text"].length()
	
	if text_length <= 40:
		return envelope_opened_short
	elif text_length <= 120:
		return envelope_opened_medium
	else:
		return envelope_opened_long
		
		
func _input_event(_viewport: Viewport, event: InputEvent, _shape_idx: int):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			_on_mouse_pressed()
			
# ОБРАБОТКА МЫШИ

func _on_mouse_pressed():
	# мышь нажата на пьсме
	mouse_pressed = true
	mouse_press_position = get_global_mouse_position()
	
	if current_state == LetterState.ON_SHELF:
		_move_to_table()
		mouse_pressed = false


func _on_mouse_released():
	# мышь отпущена
	if is_dragging:
		_stop_dragging()
	elif mouse_pressed:
		_handle_click()
	
	mouse_pressed = false

	
func _handle_click():
	"""Обрабатывает клик в зависимости от текущего состояния"""
	match current_state:
		LetterState.ON_TABLE:
			# Проверяем, не в режиме ли откладывания
			if get_tree().current_scene.has_method("_try_postpone_letter"):
				var main = get_tree().current_scene
				if main.postpone_state == main.PostponeState.SELECTING:
					main._try_postpone_letter(self)
					return
					
			# Проверяем режим подсказки
			if get_tree().current_scene.has_method("_try_show_hint_for_letter"):
				var main = get_tree().current_scene
				if main.hint_state == main.HintState.SELECTING:
					main._try_show_hint_for_letter(self)
					return
					
			
			_open_letter()
			
		LetterState.OPENED:
			close_letter()
			

func get_recipient() -> String:
	# возврат имени получателя
	return animal_names[recipient as int]
	
	
func show_detailed_stamp():
	stamp_simple.visible = false
	stamp_detailed.visible = true

func show_simple_stamp():
	stamp_simple.visible = true
	stamp_detailed.visible = false
	
	
	
func _move_to_table():
	"""Первый клик: перемещение с полки на стол"""
	if table_manager and table_manager.has_method("add_letter"):
		var slot = table_manager.add_letter(self)
		if slot == -1:
			push_warning("Нет места на столе!")
			return
			
	
	current_state = LetterState.ON_TABLE
	
	var tween = create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.set_trans(Tween.TRANS_BACK)
	
	# Плавно перемещаем на стол
	tween.tween_property(self, "position", table_position, 0.5)
	# Параллельно увеличиваем
	tween.parallel().tween_property(self, "scale", Vector2(1.2, 1.2), 0.5)
	
	tween.tween_callback(_apply_state_visuals)
	tween.tween_callback(func(): state_changed.emit(self, current_state))
	
	AudioManager.play_sfx(preload("res://assets/sounds/takeTheLetter.ogg"), -10.0)
	
func move_to_reading_position():
	# перемещение открытого пиьса вверх над его позиуией
	if current_state == LetterState.OPENED:
		var tween = create_tween()
		tween.set_ease(Tween.EASE_OUT)
		tween.set_trans(Tween.TRANS_CUBIC)
		tween.tween_property(self, "position", reading_position, 0.3)
		

func return_to_table_position():
	#возврат письма
	if current_state == LetterState.ON_TABLE or current_state == LetterState.OPENED:
		var tween = create_tween()
		tween.set_ease(Tween.EASE_OUT)
		tween.set_trans(Tween.TRANS_BACK)
		tween.tween_property(self, "position", table_position, 0.3)
		
				
func _open_letter():
	# второй клик открытие письма для чтения
	if current_state == LetterState.OPENED:
		return	
		

	if table_manager and table_manager.has_method("get_open_offset"):
		reading_position = table_manager.get_open_offset(self)
	else:
		reading_position = table_position + Vector2(0, -170)
	
	
	current_state = LetterState.OPENED
	
	var tween = create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.set_trans(Tween.TRANS_CUBIC)
	
	z_index = 70
	
	# вверх
	tween.tween_property(self, "position", reading_position, 0.4)
	tween.parallel().tween_property(self, "scale", Vector2(1.8, 1.8), 0.4)
	
	
	tween.tween_callback(_apply_state_visuals)
	
	# после показ текста
	tween.tween_callback(func():
		update_letter_content()
		letter_text_label.visible = true
		letter_text_label.z_index = 1  
	)
	
	tween.tween_callback(func(): state_changed.emit(self, current_state))
	

	stamp_detailed.visible = false
	stamp_simple.visible = false
	
	AudioManager.play_sfx(SOUND_OPEN, -10.0)
	
func close_letter():
	# закрыть письмо и вернуть на стол
	if current_state != LetterState.OPENED:
		return
			
	current_state = LetterState.ON_TABLE
	
	if letter_text_label:
		letter_text_label.visible = false
		
	z_index = 50
	
	var tween = create_tween()
	tween.set_ease(Tween.EASE_IN_OUT)
	tween.set_trans(Tween.TRANS_CUBIC)
	
	tween.tween_property(self, "position", table_position, 0.4)
	tween.parallel().tween_property(self, "scale", Vector2(1.2, 1.2), 0.4)
	
	tween.tween_callback(_apply_state_visuals)
	tween.tween_callback(func():
		letter_text_label.visible = false
		state_changed.emit(self, current_state)
		)

func remove_from_table():
	"""Убирает письмо со стола (при доставке)"""

	if current_state == LetterState.OPENED:
		letter_text_label.visible = false
		
	if table_manager and table_manager.has_method("remove_letter"):

		table_manager.remove_letter(self)
	else:
		push_error("TableManager не найден!")
	
	# Анимация исчезновения
	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 0.0, 0.3)
	tween.tween_callback(queue_free)
	
	
func _start_dragging_after_close():
	# начинает перетаскивание после закрытия

	await get_tree().create_timer(0.1).timeout
	
	if is_hovered and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		_start_dragging()

#ПЕРЕТАСКИВАНИЕ

func _start_dragging():
	# начать перетаскивание
	if current_state != LetterState.ON_TABLE:
		return
	
	is_dragging = true
	drag_offset = global_position - get_global_mouse_position()
	z_index = 45 
	
	# визуальный эффект поднятия
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1.3, 1.3), 0.1)
	
	
	envelope_sprite.modulate = Color(1.1, 1.1, 1.1, 1.0)
	
	picked_up.emit(self)
	Input.set_default_cursor_shape(Input.CURSOR_DRAG)


func _stop_dragging():
	# остановка перетаскивания
	if not is_dragging:
		return
	
	is_dragging = false
	z_index = 50
	
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1.2, 1.2), 0.1)
	
	envelope_sprite.modulate = normal_color
	
	dropped.emit(self) 
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
	
	_check_stump_collision()
	
func animate_to_new_table_position(new_position: Vector2):
	if current_state != LetterState.ON_TABLE:
		return

	
	var tween = create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.set_trans(Tween.TRANS_CUBIC)
	tween.tween_property(self, "position", new_position, 0.3)
	
	table_position = new_position
	
func _check_stump_collision():
	# проверка попадения на пенек
	# все пеньки в группе
	var stumps = get_tree().get_nodes_in_group("stumps")
	
	for stump in stumps:
		if stump is Area2D:
			# проверка пересечения
			if _is_overlapping_stump(stump):
				_deliver_to_stump(stump)
				return
	
	
func _is_overlapping_stump(stump: Area2D) -> bool:
	# проверка перекрытия с пеньком
	var distance = global_position.distance_to(stump.global_position)
	return distance < 80  # радиус захвата пенька


func _deliver_to_stump(stump: Node):
	#доставка письма к пеньку
	
	var tween = create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.set_trans(Tween.TRANS_BACK)
	
	tween.tween_property(self, "position", stump.global_position, 0.3)
	tween.parallel().tween_property(self, "scale", Vector2(0.8, 0.8), 0.3)
	tween.parallel().tween_property(self, "modulate:a", 0.0, 0.3)
	
	tween.tween_callback(queue_free)
	

func _on_delivered(stump: Node):
	"""Вызывается когда письмо доставлено"""
	# Проверяем правильность доставки
	var stump_owner = stump.animal_type if stump.has_method("get") else stump.get("animal_type")
	
	queue_free()
			
func return_to_shelf():
	"""Вернуть письмо на полку (при неправильной доставке)"""
	current_state = LetterState.ON_SHELF
	
	var tween = create_tween()
	tween.set_ease(Tween.EASE_IN_OUT)
	tween.set_trans(Tween.TRANS_BACK)
	
	tween.tween_property(self, "position", shelf_position, 0.5)
	tween.parallel().tween_property(self, "scale", Vector2(1.0, 1.0), 0.5)
	tween.tween_callback(_apply_state_visuals)
	
	

func update_debug_label():
	# обновляет отладочную метку
	if debug_label:
		var recipient_name = animal_names[recipient as int]
		if recipient_name == "???":
			debug_label.text = "Кому: ???"
		else:
			debug_label.text = "Кому: " + recipient_name

func can_be_postponed() -> bool:
	# откладывание письма не из набора
	return not is_from_set
	
func on_table_clicked():
	# обработка клика по письму на столе

	if get_tree().current_scene.has_method("_try_postpone_letter"):
		get_tree().current_scene._try_postpone_letter(self)
		return
	
	# Обычное поведение — открыть/закрыть
	if current_state == LetterState.ON_TABLE:
		_open_letter()
	elif current_state == LetterState.OPENED:
		close_letter()
		


func _display_letter_text(raw_text: String) -> void:
	if not letter_text_label:
		return

	var formatted_text = raw_text

	formatted_text = formatted_text.replace(
		"[hint]", "[color=" + HINT_COLOR + "]"
	)
	formatted_text = formatted_text.replace(
		"[/hint]", "[/color]"
	)

	letter_text_label.clear()
	letter_text_label.parse_bbcode(formatted_text)

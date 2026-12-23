extends Node2D

@export var letter_scene: PackedScene
@export var stump_scene: PackedScene

enum PostponeState { IDLE, SELECTING }
@onready var postpone_button: Button = $UI/PostponeButton
@onready var postpone_label: Label = $UI/HintLabel  # надпись "Какое письмо отложить?"
var postpone_state: PostponeState = PostponeState.IDLE


# текстуры
@export var stump_textures: Dictionary = {
	"Кабан": {
		"stump": preload("res://assets/textures/Stump/boar_stump.webp")
	},
		"Лиса": {
		"stump": preload("res://assets/textures/Stump/fox_stump.webp")
	},
		"Сова": {
		"stump": preload("res://assets/textures/Stump/owl_stump.webp")
	},
		"Медведь": {
		"stump": preload("res://assets/textures/Stump/stump_bears.webp")
	},
		"Бобр": {
		"stump": preload("res://assets/textures/Stump/stump_beavers.webp")
	},
		"Заяц": {
		"stump": preload("res://assets/textures/Stump/stump_hares.webp")
	},
		"Крот": {
		"stump": preload("res://assets/textures/Stump/stump_moles.webp")
	},
		"Волк": {
		"stump": preload("res://assets/textures/Stump/stump_wolves.webp")
	},
		"Дятел": {
		"stump": preload("res://assets/textures/Stump/stump_woodpeckers.webp")
	}
}  
@export var stamp_textures: Dictionary = {
		"Кабан": {
		"stamp": preload("res://assets/textures/Stamps/boar_stamp.png")
	},
		"Лиса": {
		"stamp": preload("res://assets/textures/Stamps/fox_stamp.webp")
	},
		"Сова": {
		"stamp": preload("res://assets/textures/Stamps/owl_stamp.webp")
	},
		"Медведь": {
		"stamp": preload("res://assets/textures/Stamps/bear_stamp.png")
	},
		"Бобр": {
		"stump": preload("res://assets/textures/Stamps/beaver_stamp.png")
	},
		"Заяц": {
		"stamp": preload("res://assets/textures/Stamps/hare_stamp.webp")
	},
		"Крот": {
		"stamp": preload("res://assets/textures/Stamps/mole_stamp.webp")
	},
		"Волк": {
		"stamp": preload("res://assets/textures/Stamps/wolv_stamp.webp")
	},
		"Дятел": {
		"stamp": preload("res://assets/textures/Stamps/woodpecker_stump.webp")
	}
} 

@onready var shelf: Node2D = $Shelf
@onready var stumps_container: Node2D = $StumpsContainer
@onready var letters_container: Node2D = $LettersContainer
@onready var day_label: Label = $UI/DayBoxContainer/DayLabel
@onready var end_day_panel: Control = $UI/EndDayPanel
@onready var stumps: Array = [$Stumps/Stump1, $Stumps/Stump2, $Stumps/Stump3]
@onready var table_manager: Node = $Table 
@onready var reputation_label: Label = $UI/RepBoxContainer/ReputationLabel 
@onready var score_label: Label = $UI/ScoreLabel       
@onready var hint_label: Label = $UI/HintLabel 
@onready var hint_button: Button = $UI/HintButton


const SHELF_Y_POSITION := 647.0  # Y координата полки
const LETTER_SPACING := 95.0   # расстояние между письмами
const STUMP_POSITIONS := [
	Vector2(359, 321),
	Vector2(659, 308),
	Vector2(962, 327)
]
const SOUND_CLICK = preload("res://assets/sounds/clicl2.ogg")

var active_letters: Array[Letter] = []
var active_stumps: Array[Stump] = []
var dragged_letter: Letter = null
var reputation: float = 100.0
var score: int = 0
var letters_for_today: Array = []  # письма приготовленные на сегодня
var current_letter_index: int = 0

enum HintState { IDLE, SELECTING }
var hint_state: HintState = HintState.IDLE

var _floating_labels: Array[Label] = []  # очередь сообщений
const MAX_FLOATING_LABELS = 3  # максимум одновременно
const LABEL_SPACING = 40  # отступ между сообщениями


		
func _ready() -> void:
	var tree = get_tree()
	if tree:
		await tree.process_frame

	# лёгкое появление
	modulate = Color(1, 1, 1, 0)
	var tween = create_tween()
	tween.tween_property(self, "modulate", Color(1, 1, 1, 1), 0.5)

	_connect_signals()
	_setup_day()
	_update_ui()
	

	if not postpone_button.pressed.is_connected(_on_postpone_pressed):
		postpone_button.pressed.connect(_on_postpone_pressed)

	 #создание надписи для откладывания
	postpone_label = Label.new()
	postpone_label.name = "PostponeLabel"
	postpone_label.text = "Какое письмо отложить?"
	postpone_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	var font = load("res://assets/fonts/Pangolin-Regular.ttf")  
	postpone_label.add_theme_font_override("font", font)
	postpone_label.add_theme_font_size_override("font_size", 25)
	postpone_label.add_theme_color_override("font_color", Color.WHITE)
	postpone_label.add_theme_color_override("font_outline_color", Color.BLACK)
	postpone_label.add_theme_constant_override("outline_size", 4)
	postpone_label.visible = false
	postpone_label.z_index = 200
	postpone_label.position = Vector2(550, 50)
	add_child(postpone_label)
	
	AudioManager.play_ambient(preload("res://assets/sounds/wind-noise_jcOeLKd7.ogg"))


	get_viewport().size_changed.connect(_on_screen_resized)
	
	# создание надписи для выбора
	if not hint_label:
		hint_label = Label.new()
		hint_label.name = "HintLabel"
		hint_label.text = "Выберите письмо для подсказки"
		hint_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		hint_label.add_theme_font_size_override("font_size", 22)
		hint_label.add_theme_color_override("font_color", Color.WHITE)
		hint_label.add_theme_color_override("font_outline_color", Color.BLACK)
		hint_label.add_theme_constant_override("outline_size", 3)
		hint_label.visible = false
		hint_label.z_index = 200
		hint_label.position = Vector2(400, 50)
		hint_label.size = Vector2(500, 40)
		add_child(hint_label)
	
	if hint_button:
		if hint_button:
			hint_button.pressed.connect(_on_hint_pressed)
			hint_button.visible = true
			hint_button.text = "ПОДСКАЗКА"
			hint_button.focus_mode = Control.FOCUS_NONE
	
#	AdManager.rewarded_completed.connect(_give_hint)
	
	## Сообщаем Яндекс Играм что игра готова
	#if Engine.has_singleton("PlaygamaBridge"):
		#var bridge = Engine.get_singleton("PlaygamaBridge")
		#if bridge.has_method("loading_api_ready"):
			#bridge.loading_api_ready()
			#
	#call_deferred("_start_game_sounds")
	## Сообщаем Яндекс Играм что игра готова
	#call_deferred("_init_yandex_sdk")
	
	


#func _input(event):
	#if event is InputEventKey and event.pressed:
		#if event.keycode == KEY_S:
			#print("=== Сохраняю вручную ===")
	#
	## ОБЪЯВЛЯЕМ data
		#var data = {
			#"current_day": GameManager.current_day,
			#"score": GameManager.score,
			#"reputation": GameManager.reputation,
			#"delivered_ids": GameManager.delivered_letter_ids,
			#"story_progress": GameManager.story_progress,
			#"postponed_letters": GameManager.postponed_letters,
			#"letters_sorted_today": GameManager.letters_sorted_today,
			#"max_letters_per_day": GameManager.max_letters_per_day,
			#"active_recipients": GameManager.active_recipients
		#}
	#
		#var file = FileAccess.open("user://save_game.json", FileAccess.WRITE)
		#if file:
			#file.store_string(var_to_str(data))
			#file.close()
			#var absolute_path = ProjectSettings.globalize_path("user://save_game.json")
		#else:
			#push_error("❌ Не удалось создать файл сохранения!")
		#
		#if event.keycode == KEY_L:
			#var path = "user://save_game.json"
			#
	#
			#if not FileAccess.file_exists(path):
		#
				#return
			## Загружаем данные напрямую
			#FileAccess.open(path, FileAccess.READ)
			#if file:
				#var content = file.get_as_text()
				#file.close()
			#
				#var dict = str_to_var(content)
				#if dict:
					## Применяем данные БЕЗ перезагрузки сцены
					#GameManager._save_loaded = true
					#GameManager.current_day = dict.get("current_day", 1)
					#GameManager.score = dict.get("score", 0)
					#GameManager.reputation = dict.get("reputation", 100.0)
					#GameManager.delivered_letter_ids = dict.get("delivered_ids", [])
					#GameManager.story_progress = dict.get("story_progress", {})
					#GameManager.postponed_letters = dict.get("postponed_letters", [])
					#GameManager.letters_sorted_today = 0
					#GameManager.max_letters_per_day = dict.get("max_letters_per_day", 10)
					#GameManager.active_recipients = dict.get("active_recipients", [])
					#
					#
					#
					## Обновляем сцену
					#_clear_letters()
					#_clear_stumps()
					#_setup_day()
					#_update_ui()
#
		#
				#
		#if event.keycode == KEY_R:
		#
			#var path = "user://save_game.json"
			#if FileAccess.file_exists(path):
				#DirAccess.remove_absolute(path)
		#
	#
			## Сбрасываем всё
			#GameManager._intro_seen = false 
			#GameManager._save_loaded = false
			#GameManager.current_day = 0
			#GameManager.score = 0
			#GameManager.reputation = 100.0
			#GameManager.letters_sorted_today = 0
			#GameManager.max_letters_per_day = 10
			#GameManager.delivered_letter_ids.clear()
			#GameManager.story_progress.clear()
			#GameManager.postponed_letters.clear()
	#
			#GameManager.start_new_day()
	#
			#_clear_letters()
			#_clear_stumps()
			#_setup_day()
			#_update_ui()
		
func _connect_signals() -> void:
#	GameManager.day_ended.connect(_on_day_ended)
	GameManager.score_changed.connect(_on_score_changed)
	GameManager.reputation_changed.connect(_on_reputation_changed)
	postpone_button.pressed.connect(_on_postpone_pressed)


			
func _setup_day() -> void:
	_clear_stumps()
	_clear_letters()
	_spawn_stumps()
	
	# Получаем письма на сегодня
	letters_for_today = LetterData.get_letters_for_day(
		GameManager.current_day,
		GameManager.active_recipients,
		GameManager.delivered_letter_ids,
		GameManager.story_progress
	)
	
	# добавление отложенных В НАЧАЛО
	if GameManager.has_postponed_letters():
		var postponed = GameManager.get_postponed_letters()
		letters_for_today = postponed + letters_for_today
	
	current_letter_index = 0
	
	# спавн первых 5 письм на полку
	_spawn_initial_letters()
	
	# кнопка отложить со второго дня
	if GameManager.current_day >= 2:
		postpone_button.visible = true
		postpone_button.text = "Отложить"
		postpone_state = PostponeState.IDLE
		postpone_label.visible = false
	else:
		postpone_button.visible = false
	
	if GameManager.current_day >= 2:
		if postpone_button:
			postpone_button.visible = true
		else:
			push_error("postpone_button равен null!")

func _clear_stumps() -> void:
	for stump in active_stumps:
		stump.queue_free()
	active_stumps.clear()

func _clear_letters() -> void:
	for letter in active_letters:
		letter.queue_free()
	active_letters.clear()

	
func _spawn_stumps() -> void:
	for i in range(3):
		var stump: Stump = stump_scene.instantiate()
		stumps_container.add_child(stump)
		stump.global_position = STUMP_POSITIONS[i]
		stump.setup(GameManager.active_recipients[i], stump_textures)
		active_stumps.append(stump)

func _name_to_animal(nimal_name: String) -> Letter.Animal:
	match nimal_name:
		"Кабан": return Letter.Animal.BOAR
		"Лиса": return Letter.Animal.FOX
		"Сова": return Letter.Animal.OWL
		"Медведь": return Letter.Animal.BEAR
		"Бобр": return Letter.Animal.BEAVER
		"Заяц": return Letter.Animal.RABBIT
		"Крот": return Letter.Animal.MOLE
		"Волк": return Letter.Animal.WOLF
		"Дятел": return Letter.Animal.WOODPECKER
		"???": return Letter.Animal.UNKNOWN 
		_:
			push_error("Неизвестное имя: " + nimal_name)
			return Letter.Animal.FOX
	
func _spawn_initial_letters() -> void:
	for i in range(5):
		if current_letter_index < letters_for_today.size():
			_spawn_letter_on_shelf(i)


	var tree = get_tree()
	if tree:
		await tree.process_frame
	for letter: Letter in active_letters:
		if letter.current_state == Letter.LetterState.ON_SHELF:  
			print("Письмо на полке, позиция x: ", letter.global_position.x)


func _on_shelf_letter_clicked(letter: Letter):
	if table_manager.has_method("has_space") and table_manager.has_space():
		letter._move_to_table()
		
		
func _on_letter_picked_up(letter: Letter) -> void:
	AudioManager.play_sfx(SOUND_CLICK, -5.0)
	dragged_letter = letter
	letters_container.move_child(letter, -1)

func _on_letter_dropped(letter: Letter) -> void:
	if not dragged_letter:
		return
	
	# проверка на какой пень упало письмо
	var dropped_on_stump: Stump = null
	for stump in active_stumps:
		if _is_letter_over_stump(letter, stump):
			dropped_on_stump = stump
			break
	
	if dropped_on_stump:
		var is_correct := dropped_on_stump.receive_letter(letter)
		
		if is_correct:
			_handle_correct_sort(letter)
		else:
			_handle_incorrect_sort(letter)
	else:
		# возврать пенька
		letter.return_to_table_position()
	
	dragged_letter = null
	

func _is_letter_over_stump(letter: Letter, stump: Stump) -> bool:
	var distance := letter.global_position.distance_to(stump.global_position)
	return distance < 80  

func _on_letter_delivered(letter: Letter):
	# вызывается при успешной доставки письма
	letter.remove_from_table()
	active_letters.erase(letter)

	
func _handle_correct_sort(letter: Letter) -> void:
	_on_letter_delivered(letter)
	active_letters.erase(letter)
	GameManager.register_correct_sort(letter.current_letter_id)
	_play_sound("correct")

	_reorganize_shelf()


	if current_letter_index < letters_for_today.size():
		_spawn_letter_on_shelf(_count_shelf_letters())
	else:
		_check_if_day_should_end()
	SaveManager.save_game()

func _handle_incorrect_sort(letter: Letter) -> void:
	GameManager.register_incorrect_sort(letter.current_letter_id)
	
	# эффект на репутации
	_flash_label(reputation_label, Color.RED)
	_show_floating_text("Хм... похоже я выбрал неправильный пень")
	_play_sound("incorrect") 
	

	_on_letter_delivered(letter)
	active_letters.erase(letter)
	_reorganize_shelf()

	if current_letter_index < letters_for_today.size():
		_spawn_letter_on_shelf(_count_shelf_letters())

	else:
		_check_if_day_should_end()
	
	SaveManager.save_game()

func _reorganize_shelf() -> void:
	# СДВИГАЕТ ВСЕ ПИСЬМА НА ПОЛКЕ ВЛЕВО 
	
	var shelf_letters: Array[Letter] = []
	for letter: Letter in active_letters:
		if letter.current_state == Letter.LetterState.ON_SHELF:
			shelf_letters.append(letter)
	

	for i in range(shelf_letters.size()):
		var letter: Letter = shelf_letters[i]
		var target_x := 210.0 + i * LETTER_SPACING
		var tween := create_tween()
		tween.tween_property(letter, "global_position:x", target_x, 0.2)
	


func _shake_screen() -> void:
	var original_pos := global_position
	var tween := create_tween()
	for i in range(5):
		var offset := Vector2(randf_range(-5, 5), randf_range(-5, 5))
		tween.tween_property(self, "global_position", original_pos + offset, 0.05)
	tween.tween_property(self, "global_position", original_pos, 0.05)

func _spawn_letter_on_shelf(slot_index: int) -> void:
	if current_letter_index >= letters_for_today.size():
		return  
	var letter_data = letters_for_today[current_letter_index]
	current_letter_index += 1
	
	var letter: Letter = letter_scene.instantiate()
	letters_container.add_child(letter)
	letter.setup_table_manager(table_manager)
	
	# позиция на полке
	var x_pos := 210 + slot_index * LETTER_SPACING
	letter.global_position = Vector2(x_pos, SHELF_Y_POSITION)
	letter.rotation_degrees = randf_range(-5, 5)
	
	
	# установка данных письма
	letter.sender = _name_to_animal(letter_data["sender"])
	letter.recipient = _name_to_animal(letter_data["recipient"])
	letter.current_letter_id = letter_data.get("id", "")


	
	if letter_data.has("sender"):
		letter.sender = _name_to_animal(letter_data["sender"])
#
	if letter_data.has("recipient"):
		letter.recipient = _name_to_animal(letter_data["recipient"])
#	
	# подключение сигналов
	letter.picked_up.connect(_on_letter_picked_up)
	letter.dropped.connect(_on_letter_dropped)

	
	active_letters.append(letter)

func _check_if_day_should_end():
	var total_handled = GameManager.letters_sorted_today + GameManager.letters_postponed_today
	print("total_handled: ", total_handled, " max: ", GameManager.max_letters_per_day, " shelf: ", _count_shelf_letters(), " index: ", current_letter_index, "/", letters_for_today.size())
	
	# день заканчивается когда доставлено ВСЁ что было в letters_for_today
	if total_handled >= letters_for_today.size():
		GameManager.max_letters_per_day = total_handled
		_end_day_directly()
		return
	
	# или если обработано >= лимита
	if total_handled >= GameManager.max_letters_per_day:
		_end_day_directly()
		return

func _end_day_directly():
	_show_floating_text("На сегодня работа закончена")
	
	# в веб версии без твинов (они блокируются)
	if OS.has_feature("web"):
		get_tree().create_timer(1.5).timeout.connect(_switch_to_summary)
	else:
		# в редакторе с красивым затемнением
		await _fade_out()
		_switch_to_summary()

	
func _switch_to_summary():
	SaveManager.save_game()  # Сохраняем перед переходом
	if GameManager.is_last_day():
		get_tree().change_scene_to_file("res://scenes/Ending.tscn")
	else:
		get_tree().change_scene_to_file("res://scenes/DaySummary.tscn")
		
		
func _flash_label(label: Label, color: Color):
	"""Подсвечивает лейбл цветом на секунду"""
	var original_color = label.modulate
	var tween = create_tween()
	tween.tween_property(label, "modulate", color, 0.2)
	tween.tween_property(label, "modulate", original_color, 0.5)


#func _init_yandex_sdk():
	## Пробуем через JavaScript напрямую
	#if OS.has_feature("web"):
		## Разблокируем аудио
		#JavaScriptBridge.eval("
			#var ctx = new (window.AudioContext || window.webkitAudioContext)();
			#ctx.resume().then(function() {
				#console.log('AudioContext разблокирован');
			#});
		#")
		#
		## Инициализация Яндекс SDK
		#JavaScriptBridge.eval("
			#if (typeof YaGames !== 'undefined') {
				#YaGames.init().then(function(ysdk) {
					#ysdk.features.LoadingAPI.ready();
					#ysdk.features.GameplayAPI.start();
					#console.log('SDK готов');
				#});
			#}
		#")
	#
	#var bridge = Engine.get_singleton("PlaygamaBridge")
	#
	## LoadingAPI.ready()
	#if bridge.has_method("loading_api_ready"):
		#bridge.loading_api_ready()
		#print("✅ LoadingAPI.ready()")
	#
	## GameplayAPI.start()
	#if bridge.has_method("gameplay_start"):
		#bridge.gameplay_start()
		#print("✅ GameplayAPI.start()")
		#
		
func _show_floating_text(text: String):
	_cleanup_floating_labels()
	
	if _floating_labels.size() >= MAX_FLOATING_LABELS:
		var oldest = _floating_labels.pop_front()
		if is_instance_valid(oldest):
			oldest.queue_free()
	
	var label = Label.new()
	label.text = text
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	var font = load("res://assets/fonts/Pangolin-Regular.ttf") 
	label.add_theme_font_override("font", font)
	label.add_theme_font_size_override("font_size", 24)
	label.add_theme_color_override("font_color", Color.WHITE)
	label.add_theme_color_override("font_outline_color", Color.BLACK)
	label.add_theme_constant_override("outline_size", 4)
	
	# позиция над предыдущими сообщениями
	var base_y = 100  
	var y_offset = _floating_labels.size() * LABEL_SPACING
	label.position = Vector2(420, base_y - y_offset) 
	label.z_index = 100
	label.modulate = Color(1, 1, 1, 0)
	
	add_child(label)
	_floating_labels.append(label)
	
	# анимация
	var tween = create_tween()
	tween.tween_property(label, "modulate:a", 1.0, 0.3)
	tween.tween_interval(3.0)
	tween.tween_property(label, "modulate:a", 0.0, 0.5)
	tween.tween_callback(func(): 
		if is_instance_valid(label):
			_floating_labels.erase(label)
			label.queue_free()
	)
	
	
func _cleanup_floating_labels():
	"""Удаляет невидимые или удалённые лейблы из очереди"""
	var to_remove = []
	for label in _floating_labels:
		if not is_instance_valid(label) or label.modulate.a <= 0.01:
			to_remove.append(label)
	for label in to_remove:
		_floating_labels.erase(label)
		
func _play_sound(sound_name: String):
	# звук
	var audio_player = AudioStreamPlayer.new()
	add_child(audio_player)
	
	# Выбираем звук ОДИН раз
	match sound_name:
		"correct":
			audio_player.stream = preload("res://assets/sounds/kalimba4.ogg")
			audio_player.volume_db = -6.0 
		"incorrect":
			audio_player.stream = preload("res://assets/sounds/kalimba2.ogg")
			audio_player.volume_db = -6.0 
		_:
			push_error("Неизвестный звук: " + sound_name)
			audio_player.queue_free()
			return
	
	
	audio_player.finished.connect(func(): 
		audio_player.queue_free()
	)
	audio_player.play()

	
func _count_shelf_letters() -> int:
	var count = 0
	for letter: Letter in active_letters:
		if letter.current_state == letter.LetterState.ON_SHELF:
			count += 1
	return count
	

func _on_postpone_pressed() -> void:
	# кнопка отложить
	if postpone_state == PostponeState.IDLE:
		postpone_state = PostponeState.SELECTING
		postpone_label.visible = true
		postpone_button.text = "Отмена"
	else:
		postpone_state = PostponeState.IDLE
		postpone_label.visible = false
		postpone_button.text = "Отложить"

func _try_postpone_letter(letter: Letter):
	if postpone_state != PostponeState.SELECTING:
		return

	# проверка можно ли отложить письмо
	if not letter.can_be_postponed():
		return

	if letter.current_state != letter.LetterState.ON_TABLE:
		return

	# сохранение данных письма
	var letter_data = _get_letter_data_by_id(letter.current_letter_id)
	if letter_data.is_empty():
		return

	# перенос письма на след день
	GameManager.postpone_letter(letter_data)


	letter.remove_from_table()
	active_letters.erase(letter)


	postpone_state = PostponeState.IDLE
	postpone_label.visible = false
	postpone_button.text = "Отложить"

	# обновление поки
	_reorganize_shelf()

	# если есть еще письма показывает следующие
	if current_letter_index < letters_for_today.size():
		_spawn_letter_on_shelf(_count_shelf_letters())
	else:
		# если новым письм нет показывает завершение дня
		_check_if_day_should_end()


func _on_letter_clicked_for_postpone(letter: Letter):
	_try_postpone_letter(letter)

func _get_letter_data_by_id(letter_id: String) -> Dictionary:
	"""Находит данные письма по id во всех базах"""
	# Обычные
	for letter in LetterData.LETTERS_DATABASE:
		if letter.get("id", "") == letter_id:
			return letter.duplicate()
	# Обучающие
	for letter in LetterData.LETTERS_TUTORIAL:
		if letter.get("id", "") == letter_id:
			return letter.duplicate()
	# Сюжетные
	for story_id in LetterData.LETTERS_STORY:
		for letter in LetterData.LETTERS_STORY[story_id]:
			if letter.get("id", "") == letter_id:
				return letter.duplicate()
	return {}

func _update_postpone_button():
	# кнопка видна со второго дня
	if GameManager.current_day >= 2:
		postpone_button.visible = true
	else:
		postpone_button.visible = false
	
func _update_ui() -> void:
	score_label.text = "Очки: %d" % GameManager.score
	reputation_label.text = "Репутация: %d" % GameManager.reputation
	day_label.text = "День %d" % GameManager.current_day

func _on_score_changed(new_score: int) -> void:
	score_label.text = "Очки: %d" % new_score

func _on_reputation_changed(new_reputation: int) -> void:
	reputation_label.text = "Репутация: %d" % new_reputation

#func _on_day_ended() -> void:
	#"""Вызывается когда лимит писем исчерпан"""
	#print("=== _on_day_ended START ===")
		## Показываем надпись
	#_show_floating_text("На сегодня работа закончена")
	#print("  после floating text")
	#_play_sound("day_end")
	#print("  после fade_out")
	#
	#AudioManager.crossfade_ambient(preload("res://assets/sounds/Night_noise.ogg"))
	#
	## Затемнение
	#await _fade_out()
	#await get_tree().create_timer(1.0).timeout
	#
	## Проверяем, последний ли день
	#if GameManager.is_last_day():
		#print("  переход на Ending")
		#get_tree().change_scene_to_file("res://scenes/Ending.tscn")
	#else:
		#print("  переход на DaySummary")
		#get_tree().change_scene_to_file("res://scenes/DaySummary.tscn")
	#
	#SaveManager.save_game()
	
func _on_screen_resized():
	# сохранение при смене ориентации
	SaveManager.save_game()

	
func _fade_out():
	# хатемнение ВСЕГО экрана 

	var canvas = CanvasLayer.new()
	canvas.name = "FadeCanvas"
	canvas.layer = 121  # максимальный слой поверх всего
	add_child(canvas)
	
	var fade = ColorRect.new()
	fade.name = "FadeOut"
	fade.color = Color(0, 0, 0, 0)
	fade.size = get_viewport().get_visible_rect().size
	fade.mouse_filter = Control.MOUSE_FILTER_STOP
	canvas.add_child(fade)
	
	var tween = create_tween()
	tween.tween_property(fade, "color", Color(0, 0, 0, 1), 1.0)
	await tween.finished
	
	canvas.queue_free()
	
	
func _on_hint_pressed():
	"""Нажата кнопка подсказки"""
	if hint_state == HintState.IDLE:
		# Проверяем, есть ли письма на столе
		var letters_on_table = _get_letters_on_table()
		if letters_on_table.is_empty():
			_show_floating_text("Нет писем на столе!")
			return
		
		# Входим в режим выбора
		hint_state = HintState.SELECTING
		hint_label.visible = true
		hint_button.text = "ОТМЕНИТЬ"
		_show_floating_text("Выберите письмо для подсказки")
	else:
		# Отменяем
		hint_state = HintState.IDLE
		hint_label.visible = false
		hint_button.text = "ПОДСКАЗКА"
		_show_floating_text("Выбор подсказки отменён")

#func _on_window_resized():
	# Обновляем позиции фона, облаков и т.д.
#	var screen_size = get_viewport().get_visible_rect().size

	
	# Обновите позиции UI элементов если нужно
	#if postpone_button:
		#postpone_button.position = Vector2(screen_size.x - 200, 50)
		
func _get_letters_on_table() -> Array[Letter]:
	# возврат письм на столе
	var result: Array[Letter] = []
	for letter: Letter in active_letters:
		if letter.current_state == letter.LetterState.ON_TABLE:
			result.append(letter)
	return result

func _try_show_hint_for_letter(letter: Letter):
	# реклама для подсказки выбранного письма
	if hint_state != HintState.SELECTING:
		return
	
	if letter.current_state != letter.LetterState.ON_TABLE:
		return
	
	# сохранение выбранного письма
	_selected_hint_letter = letter
	
	# выход из режима выбора
	hint_state = HintState.IDLE
	hint_label.visible = false
	hint_button.text = "ПОДСКАЗКА"
	
	_give_hint()

var _selected_hint_letter: Letter = null

func _give_hint():
	# подсказка после рекламв
	if not _selected_hint_letter:
		return
	
	var letter = _selected_hint_letter
	var letter_data = _get_letter_data_by_id(letter.current_letter_id)
	var hint_text = ""
	
	# проверка на письмо без адресата
	if not letter_data.is_empty() and letter_data.get("recipient", "") == "???":
		hint_text = "Это письмо для любого адресата!"
	else:
		var recipient_name = letter.animal_names[letter.recipient as int]
		
		if not letter_data.is_empty():
			var hint_type = letter_data.get("hint_type", "direct")
#			var text_preview = letter_data.get("text", "").left(60)
			
			match hint_type:
				"direct":
					hint_text = "Это письмо для '" + recipient_name + "'!"
				"hint":
					hint_text = "Это письмо для '" + recipient_name + "'!"
				"riddle":
					hint_text = "Это письмо для '" + recipient_name + "'!"
		else:
			hint_text = "Письмо для '" + recipient_name + "'"
	
	_show_floating_text(hint_text)
	_selected_hint_letter = null
	
	
func _notification(what):
	if what == NOTIFICATION_WM_WINDOW_FOCUS_IN:
		_on_game_resume()
	elif what == NOTIFICATION_WM_WINDOW_FOCUS_OUT:
		_on_game_pause()

func _on_game_pause():
	# игра приостановлена потеря фокуса
	if Engine.has_singleton("PlaygamaBridge"):
		var bridge = Engine.get_singleton("PlaygamaBridge")
		if bridge.has_method("gameplay_stop"):
			bridge.gameplay_stop()

func _on_game_resume():
	# игра возобновлена
	if Engine.has_singleton("PlaygamaBridge"):
		var bridge = Engine.get_singleton("PlaygamaBridge")
		if bridge.has_method("gameplay_start"):
			bridge.gameplay_start()

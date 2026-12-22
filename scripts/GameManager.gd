extends Node

var stumps_container: Node
var shelf: Node
var table: Node
var main_scene: Node
var max_days: int = 15
var _save_loaded: bool = false
var _intro_seen: bool = false

@export var debug_start_day: int = 0
@export var debug_reputation: float = -1.0

signal score_changed(new_score: int)
signal reputation_changed(new_reputation: int)
signal day_started
signal letter_sorted_correctly


# все адресаты
const ALL_RECIPIENTS := [
	"Кабан", "Лиса", "Сова", "Медведь", "Бобр", 
	"Заяц", "Крот", "Волк", "Дятел"
]


var all_animals: Array = [
	Stump.Animal.BOAR,
	Stump.Animal.FOX,
	Stump.Animal.OWL,
	Stump.Animal.BEAR,
	Stump.Animal.BEAVER,
	Stump.Animal.RABBIT,
	Stump.Animal.MOLE,
	Stump.Animal.WOLF,
	Stump.Animal.WOODPECKER
]
var today_animals: Array = []
var stump_positions: Array[Vector2] = [
	Vector2(296, 419),
	Vector2(611, 408),
	Vector2(917, 404),
	
]


var current_day: int = 0
var score: int = 0
var reputation: float = 50.0
var letters_sorted_today: int = 0
var letters_postponed_today: int = 0 
var max_letters_per_day: int = 10
var mistakes_today: int = 0
var total_letters_per_day: int = 10  # rкол-во писем для сортировкеи за день
var stump_scene: PackedScene = preload("res://scenes/Stump.tscn")
var sound_correct: AudioStream = preload("res://assets/sounds/kalimba4.ogg")
var sound_incorrect: AudioStream = preload("res://assets/sounds/kalimba2.ogg")

# текущие активные пеньки
var active_recipients: Array = []

# отложенные письма
var postponed_letters: Array = []

# отслеживание доставленных писем и сюжетов
var delivered_letter_ids: Array = []
var story_progress: Dictionary = {}  # {story_id: {last_step: int, last_correct: bool, ended: bool}}
var shown_story_endings: Array[String] = []  # Какие концовки уже показаны

func _ready() -> void:

	await get_tree().process_frame
	_setup_game()
	if debug_start_day > 0:
		current_day = debug_start_day
		for i in range(debug_start_day - 1):
			_select_random_recipients()
			
	if debug_reputation >= 0:
		reputation = debug_reputation
		score = 50
	
	
	_setup_level()
	


func _setup_level():
	# проверка что списо кне пустой
	if ALL_RECIPIENTS.is_empty():
		push_error("ALL_RECIPIENTS is empty!")
		return
	
 # Копируем вручную в обычный массив для shuffle
	var shuffled: Array = []
	for recipient in ALL_RECIPIENTS:
		shuffled.append(recipient)
	
	shuffled.shuffle()
	


func get_active_recipients() -> Array[String]:
	return active_recipients
	
func _setup_game():
	var stumps = get_tree().get_nodes_in_group("stumps")
#	print("Found ", stumps.size(), " stumps")
	
	var letters = get_tree().get_nodes_in_group("letters")
#	print("Found ", letters.size(), " letters")


func get_all_stumps() -> Array:
	return get_tree().get_nodes_in_group("stumps")


func get_all_letters() -> Array:
	return get_tree().get_nodes_in_group("letters")

func has_seen_intro() -> bool:
	return _intro_seen

func set_intro_seen():
	_intro_seen = true
	
	
func setup_day(day_number: int):
	# очистка старых пенькоыв
	for child in stumps_container.get_children():
		child.queue_free()
	
	# рандомное животное
	var animals_count = get_animals_count_for_day(day_number)
	today_animals = select_random_animals(animals_count)
	 # создание пеньков
	for i in range(today_animals.size()):
		var stump = stump_scene.instantiate()
		stump.position = stump_positions[i]
		stump.set_animal(today_animals[i])
		stumps_container.add_child(stump)
	
func select_random_animals(count: int) -> Array:
	var shuffled = all_animals.duplicate()
	shuffled.shuffle()
	return shuffled.slice(0, count)

func get_animals_count_for_day(day: int) -> int:
	# прогрессия сложности
	match day:
		1, 2: return 3
		3, 4: return 4
		5, 6: return 5
		_: return min(6 + (day - 7) / 2, 9)
		
func start_new_day() -> void:
	current_day += 1
	letters_sorted_today = 0
	letters_postponed_today = 0
	max_letters_per_day = 10 + postponed_letters.size()
	
	_select_random_recipients()
	day_started.emit()
	
	
func _select_random_recipients() -> void:
	var shuffled := ALL_RECIPIENTS.duplicate()
	shuffled.shuffle()
	active_recipients = []
	for i in range(3):
		active_recipients.append(shuffled[i])

func add_score(amount: int = 1) -> void:
	score += amount
	score_changed.emit(score)

func lose_reputation(amount: int = 1) -> void:
	reputation -= amount
	reputation = max(0, reputation)
	reputation_changed.emit(reputation)

func register_correct_sort(letter_id: String = "") -> void:
	score += 1
	reputation = min(reputation + 0.5, 100.0)
	letters_sorted_today += 1
	score_changed.emit(score)
	reputation_changed.emit(int(reputation))
	letter_sorted_correctly.emit()
	if letter_id != "":
		delivered_letter_ids.append(letter_id)
		_update_story_progress(letter_id, true)
	
	_check_day_end()

func register_incorrect_sort(letter_id: String = "") -> void:
	reputation = max(reputation - 1.0, 0.0)
	letters_sorted_today += 1
	reputation_changed.emit(int(reputation))
	if letter_id != "":
		delivered_letter_ids.append(letter_id)
		_update_story_progress(letter_id, false)
	
	_check_day_end()

func play_sound(sound_name: String):
	var audio_player = AudioStreamPlayer.new()
	GameManager.add_child(audio_player)
	
	match sound_name:
		"correct":
			audio_player.stream = sound_correct
		"incorrect":
			audio_player.stream = sound_incorrect
	
	audio_player.finished.connect(func(): audio_player.queue_free())
	audio_player.play()
	
func mark_story_ending_shown(story_id: String):
	if not story_id in shown_story_endings:
		shown_story_endings.append(story_id)

func was_story_ending_shown(story_id: String) -> bool:
	return story_id in shown_story_endings
	
func _update_story_progress(letter_id: String, was_correct: bool) -> void:
	"""Обновляет прогресс сюжета после доставки письма"""
	for story_id in LetterData.LETTERS_STORY:
		for step in LetterData.LETTERS_STORY[story_id]:
			if step["id"] == letter_id:
				story_progress[story_id] = {
					"last_step": step["step"],
					"last_correct": was_correct
				}
				
				return


func _check_day_end() -> void:
	var total_handled = letters_sorted_today + letters_postponed_today


func end_day() -> void:
	var result: String
	if mistakes_today == 0:
		result = "good"
	elif mistakes_today <= 3:
		result = "neutral"
	else:
		result = "bad"
	
#	day_ended.emit(result)

func is_recipient_active(recipient: String) -> bool:
	return recipient in active_recipients


func can_postpone() -> bool:
	return current_day >= 2

func postpone_letter(letter_data: Dictionary) -> void:
	# откладывание на след день
	postponed_letters.append(letter_data.duplicate())
	letters_postponed_today += 1
	_check_day_end()


func get_postponed_letters() -> Array:
	# возвращение и очищение отложенных письм 
	var letters = postponed_letters.duplicate()
	postponed_letters.clear()
	return letters
	
func has_postponed_letters() -> bool:
	return postponed_letters.size() > 0
	
func is_postponed_letter(letter_id: String) -> bool:
	for letter in postponed_letters:
		if letter.get("id", "") == letter_id:
			return true
	return false

func is_last_day() -> bool:
	return current_day >= max_days

func get_ending_type() -> String:
	if reputation >= 75:
		return "good"
	else:
		return "bad"

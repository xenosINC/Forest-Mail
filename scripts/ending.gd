extends Control

@onready var title_label = $TitleLabel
@onready var ending_text = $EndingText
@onready var stats_label = $StatsLabel
@onready var restart_button = $RestartButton

const TEXT_COLOR = Color("5a2d04")

func _ready():
	# цвет текста
	_apply_text_color(title_label)
	_apply_text_color(ending_text)
	_apply_text_color(stats_label)
	
	# определение концовки
	var ending_type = GameManager.get_ending_type()
	
	if ending_type == "good":
		_setup_good_ending()
	else:
		_setup_bad_ending()
	
	# статы
	stats_label.text = "Очки: " + str(GameManager.score) + " | Репутация: " + str(int(GameManager.reputation))
	
	# кнопка перезапуска
	restart_button.pressed.connect(_on_restart_pressed)
	
	# анимация появления
	modulate = Color(1, 1, 1, 0)
	var tween = create_tween()
	tween.tween_property(self, "modulate", Color(1, 1, 1, 1), 1.0)

func _setup_good_ending():
	title_label.text = "★ Концовка 1 из 2 пройдена! ★"
	ending_text.text = """
	Почтальон справился отлично! Благодаря твоей усердной работе, Лесная Почта стала известна на весь лес. Звери доверяли тебе свои секреты, признания и даже рецепты варенья.
	В лесу основали почтовое отделение с птицами-доставщиками. Совы разносили письма по утрам, дятлы — в обед, а колибри доставляли срочные телеграммы.
	Письма стали не просто средством связи — они стали традицией. Каждую осень звери пишут друг другу благодарственные письма.
	А ты? Ты стал легендой Лесной Почты.
	"""

func _setup_bad_ending():
	title_label.text = "★ Концовка 2 из 2 пройдена ★"
	ending_text.text = """
	Увы, почтальон не справился... Письма терялись, звери ссорились, репутация падала. Сова отказалась работать, Медведь перестал писать, а Дятел стучал от злости в 4 утра.
	Почтальон уволился. Теперь он работает доставщиком еды в соседнем лесу. Говорят, там платят желудями.
	Но иногда, глядя на пролетающих птиц, он вспоминает старые времена... и вздыхает.
	"""

func _apply_text_color(label: Control):
	if label is Label:
		label.add_theme_color_override("font_color", TEXT_COLOR)
	elif label is RichTextLabel:
		label.add_theme_color_override("default_color", TEXT_COLOR)

func _on_restart_pressed():
	# очистка сохранений
	if OS.has_feature("web"):
		# веб чистка localStorage
		JavaScriptBridge.eval("localStorage.removeItem('forest_mail_save');")
	else:
		# редактор удаление файла
		var path = "user://save_game.json"
		if FileAccess.file_exists(path):
			DirAccess.remove_absolute(path)
	
	# сброс
	GameManager._save_loaded = false
	GameManager.current_day = 0
	GameManager.score = 0
	GameManager.reputation = 100.0
	GameManager.delivered_letter_ids.clear()
	GameManager.story_progress.clear()
	GameManager.postponed_letters.clear()
	GameManager.letters_sorted_today = 0
	GameManager.letters_postponed_today = 0
	GameManager.max_letters_per_day = 10
	
	var tween = create_tween()
	tween.tween_property(self, "modulate", Color(1, 1, 1, 0), 0.8)
	tween.tween_callback(func():
		GameManager.start_new_day()
		get_tree().change_scene_to_file("res://scenes/main.tscn")
	)

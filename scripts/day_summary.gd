extends Control

#@onready var dark_bg = $DarkBackground
@onready var day_label = $DayLabel
@onready var night_text = $NightText
@onready var score_label = $ScoreLabel
@onready var reputation_label = $ReputationLabel
@onready var rating_label = $RatingLabel
@onready var continue_button = $ContinueButton
@onready var story_text = $StoryText
@onready var next_day_button = $NextDayButton
@onready var background = $Background
@onready var background2 = $Background2
@onready var main_story_label: RichTextLabel = $MainStoryLabel


const TEXT_COLOR = Color("523f2b")  # темно коричневый

# фоновые картинки
const BACKGROUNDS = [
	preload("res://assets/textures/backgrounds/night_13.webp"),
	preload("res://assets/textures/backgrounds/night_14.webp")
]

func _ready():
	# затемнение офф
	for child in get_children():
		if child is ColorRect:
			child.color = Color(0, 0, 0, 0)
			child.visible = false
		if child is CanvasLayer:
			for subchild in child.get_children():
				if subchild is ColorRect:
					subchild.color = Color(0, 0, 0, 0)
	
	modulate = Color.WHITE
	
	
	day_label.modulate = Color(1, 1, 1, 0)
	night_text.modulate = Color(1, 1, 1, 0)
	score_label.modulate = Color(1, 1, 1, 0)
	reputation_label.modulate = Color(1, 1, 1, 0)
	rating_label.modulate = Color(1, 1, 1, 0)
	continue_button.modulate = Color(1, 1, 1, 0)
	story_text.modulate = Color(1, 1, 1, 0)
	next_day_button.modulate = Color(1, 1, 1, 0)
	background2.modulate = Color(1, 1, 1, 0)

	# начало с темноты и плавное появление
	var tween = create_tween()
	modulate = Color(1, 1, 1, 0)
	tween.tween_property(self, "modulate", Color(1, 1, 1, 1), 1.0)
	
	continue_button.visible = false
	story_text.visible = false
	next_day_button.visible = false
	
	# случайный фон
	background.texture = BACKGROUNDS[randi() % BACKGROUNDS.size()]
	
	# фон во весь экран
	background.size = get_viewport().get_visible_rect().size
	background.stretch_mode = TextureRect.STRETCH_SCALE
	background.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	
	# цвет ко всему тексту
	day_label.add_theme_color_override("font_color", TEXT_COLOR)
	night_text.add_theme_color_override("font_color", TEXT_COLOR)
	score_label.add_theme_color_override("font_color", TEXT_COLOR)
	reputation_label.add_theme_color_override("font_color", TEXT_COLOR)
	rating_label.add_theme_color_override("font_color", TEXT_COLOR)
	story_text.add_theme_color_override("default_color", TEXT_COLOR)
	
	# заполнение данных
	_update_labels()
	
	_update_main_story()
	
	# плавное появление из темноты
	_play_sound("day_end")
	#tween.tween_property(self, "modulate", Color(1, 1, 1, 0), 0.0)
	#tween.tween_property(self, "modulate", Color(1, 1, 1, 1), 0.5)
	
	# начало анимации
	_start_intro_animation()

func _update_labels():
	day_label.text = "Рабочий день " + str(GameManager.current_day) + " пройден"
	score_label.text = "Очки: " + str(GameManager.score)
	reputation_label.text = "Репутация: " + str(int(GameManager.reputation))
	rating_label.text = "Оценка: " + _get_rating()
	
	# определение текста от репутации
	if GameManager.reputation <= 72:
		night_text.text = "Сегодня ночью вас беспокоил шум..."
	else:
		night_text.text = "Сегодня ночью в лесу тихо"
	
	story_text.text = _get_story_text()

func _start_intro_animation():
	# звук конца дня
	_play_sound("day_end")
	
	var tween = create_tween()
	
	
	# 2. 
	tween.tween_interval(0.3)
	tween.tween_property(day_label, "modulate", Color(1, 1, 1, 1), 0.8)
	
	# 3. текст ночи 
	tween.tween_interval(0.5)
	tween.tween_property(night_text, "modulate", Color(1, 1, 1, 1), 0.8)
	
	# 4. статистика 
	tween.tween_interval(0.5)
	tween.tween_property(score_label, "modulate", Color(1, 1, 1, 1), 0.6)
	tween.parallel().tween_property(reputation_label, "modulate", Color(1, 1, 1, 1), 0.6)
	tween.parallel().tween_property(rating_label, "modulate", Color(1, 1, 1, 1), 0.6)
	
	# 5. кнопка 
	tween.tween_interval(0.3)
	tween.tween_callback(func(): continue_button.visible = true)
	tween.tween_property(continue_button, "modulate", Color(1, 1, 1, 1), 0.5)

func _on_continue_pressed():
	var tween = create_tween()
	
	tween.tween_property(score_label, "modulate", Color(1, 1, 1, 0), 0.4)
	tween.parallel().tween_property(reputation_label, "modulate", Color(1, 1, 1, 0), 0.4)
	tween.parallel().tween_property(rating_label, "modulate", Color(1, 1, 1, 0), 0.4)
	tween.parallel().tween_property(continue_button, "modulate", Color(1, 1, 1, 0), 0.4)
	tween.parallel().tween_property(day_label, "modulate", Color(1, 1, 1, 0), 0.4)
	tween.parallel().tween_property(night_text, "modulate", Color(1, 1, 1, 0), 0.4)
	
	tween.tween_callback(func():
		continue_button.visible = false
		story_text.visible = true
		main_story_label.visible = true
	)
	
	# сюжет и кнопка следующий день
	tween.tween_property(background2, "modulate", Color(1, 1, 1, 1), 0.1)
	tween.tween_property(story_text, "modulate", Color(1, 1, 1, 1), 0.8)
	tween.tween_property(main_story_label, "modulate", Color(1, 1, 1, 1), 0.8)
	tween.tween_interval(0.5)
	tween.tween_callback(func(): next_day_button.visible = true)
	tween.tween_property(next_day_button, "modulate", Color(1, 1, 1, 1), 0.5)


func _update_main_story():
	"""Общий сюжет, зависящий от номера дня"""
	var day = GameManager.current_day
	var text = _get_story_for_day(day)
	main_story_label.text = text

func _get_story_for_day(day: int) -> String:
	match day:
		1:
			return "ВОЛЧЬЯ СТАЯ ОТРЕКЛАСЬ ОТ «БЕШЕНОГО ЗУБА» \n\nИзлишняя агрессия вождя вынудила стаю выбирать: новый лидер или распад?\n\n«Ну и правильно сделали, что выгнали...»"
		
		2:
			return "ПОЧТОВОЕ ОТДЕЛЕНИЕ БЬЁТ ТРЕВОГУ: КОНВЕРТЫ БЕЗ АДРЕСАТОВ \n\nПочтальон вынужден читать все письма подряд. Лес в замешательстве.\n\n«А кто на меня пожалуется? Я сам себе начальник...»"
		
		3:
			return "КРОТЫ НАШЛИ НОВЫЙ ИСТОЧНИК ВОДЫ: ПРОПАВШИЙ ЗАЙЧОНОК ВЕРНУЛСЯ ДОМОЙ \n\nНайден живым и здоровым. В шарфике.\n\n«О! Хорошая новость. Жив, здоров — и ладно»"
		
		4:
			return "ДЯТЛЫ АТАКОВАЛИ МЕДВЕДЯ У УЛЬЯ: ТОТ ЗАБРАЛСЯ НА ВЕРШИНУ И НЕ МОЖЕТ СЛЕЗТЬ \n\nСпрятаться на дереве от дятлов было не лучшим решением. Требуется помощь.\n\n«Михаил Потапыч, ну на хрена ты на дерево полез? Теперь сиди, жди спасателей. Эх, дурень...»"
		
		5:
			return "СЕМЕЙСТВО МЕДВЕДЕЙ УЕХАЛО НА ЮГ: «У НАС ТЕПЕРЬ СВОЙ ПЛЯЖ» \n\nА в это время в лесу замечен кабан, кусающий всех подряд. Будьте осторожны.\n\n«Без медведей как-то тише, но скучнее... »"
		
		6:
			return "ЛИСА УЛИЧЕНА В ПРОПАГАНДЕ «КОКА-КОЛЫ»: ЗАБАСТОВКА БОБРОВ ПЕРЕШЛА В ДРАКУ \n\nПричина — задержка зарплаты корой. Пострадавшие есть.\n\n«Ребята, вы серьёзно? Драться из-за коры? Эх, молодёжь. Я в ваши годы за шишки такие бои устраивал… Ладно, не буду врать»"
		
		7:
			return "РАНЕНЫЕ БОБРЫ ДОСТАВЛЕНЫ К ВРАЧАМ: ВИНОВНИКИ СКРЫЛИСЬ \n\nЛесная хроника призывает к бдительности. Не стойте рядом с дракой.\n\n«Бедолаги. Надеюсь, зубы не повыбивали...»"
		
		8:
			return "ЛЕСНАЯ ЛИХОРАДКА: ОБЕЗУМИВШИЕ ЖИВОТНЫЕ ЗАМЕЧЕНЫ У СТАРОЙ ТРОПЫ \n\nМотивы и причины неясны. Берегите детей и не ходите в одиночку.\n\n«Очуметь. Да тут целая эпидемия…»"
		
		9:
			return "ТАИНСТВЕННАЯ БОЛЕЗНЬ ОХВАЧИВАЕТ ЛЕС: ЖИТЕЛИ ГОТОВЯТСЯ К ИСХОДУ \n\nЕсли ситуация не изменится — лесным придётся искать новый дом.\n\n«Новый дом? Куда я пойду? Нет уж.»"
		
		10:
			return "МЕДВЕДЬ ВЫСТАВИЛ НА ПРОДАЖУ КОЛЛЕКЦИЮ ПЧЁЛ: «ИМ БОЛЕЕ 100 ЛЕТ» \n\nЛесные жители сомневаются в подлинности. Экспертиза не проводилась.\n\n«Купить, что ли, парочку? Для развода...»"
		
		11:
			return "ЗАЯЦ ПРОВЁЛ НОЧЬ В БЕЛИЧЬЕМ ДУПЛЕ: НЕСЧАСТНЫЙ СЛУЧАЙ ИЛИ ПЛАНОВЫЙ ОТДЫХ? \n\nОчевидцы: белки затаскивали косого обратно. Кабаны открыли набор в советники.\n\n «А мне бы кто помог сумку дотащить…» "
		
		12:
			return "СОВЫ НАЧАЛИ ИССЛЕДОВАНИЕ БОЛЕЗНИ: «ШАНСЫ НЕВЕЛИКИ, НО ОНИ ЕСТЬ» \n\nГлава врачей Сова допускает обращение к людям в крайнем случае.\n\n«Люди? Серьёзно? Сова, ты с ума сошла?»"
		
		13:
			return "КРОТЫ УСТРОИЛИ ПОДЗЕМНУЮ ИМПЕРИЮ: ТОННЕЛИ ОБНАРУЖЕНЫ ПРЯМО ПОД НОГАМИ \n\nВолки провели рейд, но система оказалась слишком большой. Империя не сдаётся. \n\n«Кроты, я вашу нору уважаю. Но чтоб целую империю под землёй построить? Молодцы, чёрт возьми»"
		
		14:
			return "ЧРЕЗВЫЧАЙНОЕ РЕШЕНИЕ: ЛЕКАРСТВО ОТ БОЛЕЗНИ БУДУТ ПЕРЕДАВАТЬ ПО ПОЧТЕ \n\nС этого дня ВАЖНО чётко помечать адресата на каждом конверте. Цена ошибки — жизнь. \n\n«Эх, только бы сумка выдержала...»"
		
		15:
			return ""
		
		_:
			return ""
			
func _on_next_day_pressed():
	# звук перехода
	_play_sound("new_day")
	SaveManager.save_game()
	
	
	# затемнение
	var tween = create_tween()
#	tween.tween_property(background2, "modulate", Color(1, 1, 1, 0), 1.0)
	tween.tween_property(self, "modulate", Color(1, 1, 1, 0), 0.8)
	await tween.finished
	
	GameManager.start_new_day()
	# проверка последний ли день
	if GameManager.is_last_day():
		get_tree().change_scene_to_file("res://scenes/Ending.tscn")
	else:
		get_tree().change_scene_to_file("res://scenes/main.tscn")


# МЕСТО ДЛЯ СЮЖЕТНЫХ ТЕКСТОВ ПОСЛЕ ДНЯ

func _get_story_text() -> String:
	var text = ""
	
	for story_id in GameManager.story_progress:
		var prog = GameManager.story_progress[story_id]
		
		# если сюжет завершён И ещё не показывался - сюжетный текст
		if prog.get("ended", false) and not GameManager.was_story_ending_shown(story_id):
			# отметка
			GameManager.mark_story_ending_shown(story_id)
			
			match story_id:
				"story_oak_secret":
					if prog.get("last_correct", false):
						text += "Карта найдена! Медведь вспомнил старый рецепт варенья. В лесу запахло малиной.\n\n"
					else:
						text += "Сова расстроена — Дятел не получил письмо. Тайна дупла осталась нераскрытой.\n\n"
				
				"story_noise_secret":
					if prog.get("last_correct", false):
						text += "Лиса и Дятел помирились! Варенье было отменным. По утрам снова тихо.\n\n"
					else:
						text += "Лиса всё ещё злится на Дятла. Конфликт не улажен.\n\n"
				
				"story_moles_drama_secret":
					if prog.get("ended", false):
						text += "У кротов будет пополнение! Под землёй роют новую детскую.\n\n"
				
				"story_rabbit_family_secret":
					if prog.get("last_correct", false):
						text += "Зайка в безопасности! Бабушка связала новый шарфик — по размеру.\n\n"
				
				"story_missing_leaves_secret":
					if prog.get("last_correct", false):
						text += "Листья нашлись! Волк утеплил логово, Сова пополнила гербарий.\n\n"
				
				"story_surveillance_secret":
					if prog.get("last_correct", false):
						text += "Дятлы завершили наблюдение. Медведь — настоящий! Просто очень тихий.\n\n"
					else:
						text += "Медведь наблюдает за дятлами в ответ. Война слежки продолжается.\n\n"
	
	if text == "":
		text = "Лесная почта продолжает работу. Завтра будет новый день и новые письма."
	
	return text

func _get_rating() -> String:
	var rep = GameManager.reputation
	if rep >= 90: return "Отлично! Лес вас любит!"
	elif rep >= 70: return "Хорошо! Звери довольны."
	elif rep >= 50: return "Неплохо, но можно лучше."
	elif rep >= 30: return "Звери начинают сомневаться..."
	else: return "Плохо! Почтовая служба под угрозой!"

func _play_sound(sound_name: String):
	var audio_player = AudioStreamPlayer.new()
	add_child(audio_player)
	
	match sound_name:
		"day_end":
			audio_player.stream = preload("res://assets/sounds/kalimba3.ogg")
			audio_player.volume_db = -6.0 
		"new_day":
			audio_player.stream = preload("res://assets/sounds/kalimba1.ogg")
			audio_player.volume_db = -6.0 
	
	audio_player.finished.connect(func(): audio_player.queue_free())
	audio_player.play()

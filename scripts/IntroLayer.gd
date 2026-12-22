extends CanvasLayer

@export var images: Array[Texture2D] = []
@export var texts: Array[String] = []
@export var pencil_sounds: Array[AudioStream] = []

@onready var img1 = $ImageDisplay1
@onready var img2 = $ImageDisplay2
@onready var liner = $liner
@onready var story_label = $StoryLabel
@onready var skip_button = $SkipButton
@onready var dark_bg = $DarkBg

const FADE_DURATION = 2.0   # тпймер плавного появления
const DISPLAY_TIME = 1.7    # пауза после полного появления

var _started: bool = false

func _ready():
	if _started:
		return
	_started = true

	var has_save = false
	if OS.has_feature("web"):
		var result = JavaScriptBridge.eval("localStorage.getItem('forest_mail_save');")
		has_save = (result != null and result != "null" and result != "")
	else:
		has_save = FileAccess.file_exists("user://save_game.json")
	
	if has_save or GameManager._intro_seen:
		queue_free()
		return
	
	if images.is_empty():
		queue_free()
		return
	

	img1.modulate = Color(1, 1, 1, 0)
	img2.modulate = Color(1, 1, 1, 0)
	story_label.modulate = Color(1, 1, 1, 0)
	skip_button.modulate = Color(1, 1, 1, 0)
	
	skip_button.pressed.connect(_skip_intro)
	
	# плавное появление кнопки
	var tween = create_tween()
	tween.tween_property(skip_button, "modulate", Color(1, 1, 1, 0.7), 1.0)
	
	_play_sequence()
	

	await get_tree().create_timer(0.5).timeout
	
	# Принудительно создаём звук чтобы разбудить аудио
	var test_player = AudioStreamPlayer.new()
	add_child(test_player)
	if pencil_sounds.size() > 0:
		test_player.stream = pencil_sounds[0]
		test_player.volume_db = -40
		test_player.play()
	await get_tree().create_timer(0.1).timeout
	test_player.volume_db = -40  
	test_player.play()
	await get_tree().create_timer(0.1).timeout
	test_player.queue_free()
	

func _play_sequence():
	# первая картинка
	img1.texture = images[0]
	img1.z_index = 1
	img2.z_index = 0
	story_label.text = texts[0] if texts.size() > 0 else ""
	
	var tween = create_tween()
	tween.set_parallel(true)
	tween.tween_property(img1, "modulate", Color(1, 1, 1, 1), FADE_DURATION)
	tween.tween_property(story_label, "modulate", Color(1, 1, 1, 1), FADE_DURATION)
	
	if pencil_sounds.size() > 0:
		AudioManager.play_sfx(pencil_sounds[0], -5.0)
	
	await tween.finished
	await get_tree().create_timer(DISPLAY_TIME).timeout
	
	# флаг какая картинка сейчас активна
	var active_is_img1: bool = true
	
	
	for i in range(1, images.size()):
		
		# звук
		if pencil_sounds.size() > 0:
			var sound_index = i % pencil_sounds.size()
			AudioManager.play_sfx(pencil_sounds[sound_index], -5.0)
			
		var old_img = img1 if active_is_img1 else img2
		var new_img = img2 if active_is_img1 else img1
		
		# ВАЖНО: новая картинка поверх старой
		new_img.z_index = 2  
		old_img.z_index = 1  
		
	
		new_img.texture = images[i]
		new_img.modulate = Color(1, 1, 1, 0)
		story_label.text = texts[i] if i < texts.size() else ""
		
		
		var fade_in = create_tween()
		fade_in.set_parallel(true)
		fade_in.tween_property(new_img, "modulate", Color(1, 1, 1, 1), FADE_DURATION)
		fade_in.tween_property(story_label, "modulate", Color(1, 1, 1, 1), FADE_DURATION)
		
		await fade_in.finished
		
		# старая картинка исчезает
		old_img.modulate = Color(1, 1, 1, 0)
		old_img.z_index = 0
	
		await get_tree().create_timer(DISPLAY_TIME).timeout
		
		# смена активного слоя
		active_is_img1 = not active_is_img1
	
	_show_ending_text()


func _show_ending_text():
	# центрирование текста
	story_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	story_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	story_label.size = get_viewport().get_visible_rect().size  # на весь экран
	story_label.position = Vector2.ZERO
	
	# хатемнение
	var tween = create_tween()
	tween.set_parallel(true)
	tween.tween_property(dark_bg, "color", Color(0, 0, 0, 0.8), 1.5)
	tween.tween_property(img1, "modulate", Color(1, 1, 1, 0), 1.0)
	tween.tween_property(img2, "modulate", Color(1, 1, 1, 0), 1.0)
	tween.tween_property(liner, "modulate", Color(1, 1, 1, 0), 1.0)
	tween.tween_property(skip_button, "modulate", Color(1, 1, 1, 0), 0.5)
	
	await tween.finished
	
	# текст 1
	story_label.text = "И  теперь  ни  он,  ни  вы  не  знаете,  кому  что  предназначалось…"
	story_label.modulate = Color(1, 1, 1, 0)
	
	var text_tween = create_tween()
	text_tween.tween_property(story_label, "modulate", Color(1, 1, 1, 1), 1.5)
	
	await text_tween.finished
	await get_tree().create_timer(2.0).timeout
	
	# исчезновение текста
	var fade_text = create_tween()
	fade_text.tween_property(story_label, "modulate", Color(1, 1, 1, 0), 0.8)
	
	await fade_text.finished
	await get_tree().create_timer(0.5).timeout
	
	# текст 2
	story_label.text = "Начнём  разбираться"
	story_label.modulate = Color(1, 1, 1, 0)
	
	var final_text = create_tween()
	final_text.tween_property(story_label, "modulate", Color(1, 1, 1, 1), 1.0)
	
	await final_text.finished
	await get_tree().create_timer(1.5).timeout
	
	# исчезновение последнего текста
	var fade_final = create_tween()
	fade_final.tween_property(story_label, "modulate", Color(1, 1, 1, 0), 0.8)
	
	await fade_final.finished
	await get_tree().create_timer(0.3).timeout
	
	_finish_intro()
	
func _skip_intro():
	var tween = create_tween()
	tween.set_parallel(true)
	tween.tween_property(img1, "modulate", Color(1, 1, 1, 0), 0.3)
	tween.tween_property(img2, "modulate", Color(1, 1, 1, 0), 0.3)
	tween.tween_property(story_label, "modulate", Color(1, 1, 1, 0), 0.3)
	tween.tween_property(skip_button, "modulate", Color(1, 1, 1, 0), 0.3)
	tween.tween_callback(_finish_intro)

func _finish_intro():
	GameManager._intro_seen = true  
	SaveManager.save_game()        
	queue_free()

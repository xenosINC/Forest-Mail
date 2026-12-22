extends Control

@export var images: Array[Texture2D] = []  # 8 картинок
@export var texts: Array[String] = []      # 8 текстов

@onready var image_display = $ImageDisplay
@onready var story_label = $StoryLabel
@onready var skip_button = $SkipButton


const PENCIL_SOUND = preload("res://assets/sounds/pencil4.ogg")  # звук карандаша
const FADE_DURATION = 0.8
const DISPLAY_DURATION = 3.0  # таймер картинок

var _current_index: int = 0
var _is_showing: bool = false  # защита от двойного вызова
var _started: bool = false
var _tree: SceneTree

func _ready():
	if _started:
		return
	_started = true
	# Сохраняем ссылку на дерево СРАЗУ
	_tree = get_tree()
	# проверяем первый ли это запуск

	
	if images.is_empty():
		_start_game()
		return
		
	var has_save = false
	if OS.has_feature("web"):
		var result = JavaScriptBridge.eval("localStorage.getItem('forest_mail_save');")
		has_save = (result != null and result != "null" and result != "")
	else:
		has_save = FileAccess.file_exists("user://save_game.json")
	
	if has_save or GameManager._intro_seen:
		queue_free()
		return
		
	if GameManager.has_seen_intro():
		_start_game()
		return
	
	# начальное состояние
	image_display.visible = false
	story_label.visible = false
	# кнопка пропуска
	skip_button.pressed.connect(_skip_intro)
	
	_play_sequence()

func _play_sequence():
	for i in range(images.size()):
		
		image_display.texture = images[i]
		story_label.text = texts[i] if i < texts.size() else ""
		image_display.visible = true
		story_label.visible = true
		
		# звук
		if PENCIL_SOUND:
			AudioManager.play_sfx(PENCIL_SOUND, -5.0)
		
		await _tree.create_timer(3.0).timeout
		
		image_display.visible = false
		story_label.visible = false
		
		await _tree.create_timer(0.5).timeout
	

	_finish_intro()
	
func _show_next_image():
	if _is_showing: 
		return
		
	_is_showing = true
	var has_save = false
	if _current_index >= images.size():
		_finish_intro()
		return
	
	image_display.texture = images[_current_index]
	story_label.text = texts[_current_index] if _current_index < texts.size() else ""
	
	# анимация появления
	var tween = create_tween()
	tween.set_parallel(true)
	tween.tween_property(image_display, "modulate", Color(1, 1, 1, 1), FADE_DURATION)
	tween.tween_property(story_label, "modulate", Color(1, 1, 1, 1), FADE_DURATION)
	
	# звук карандаша
	AudioManager.play_sfx(PENCIL_SOUND, -5.0)
	
	
	var tween2 = create_tween()
	tween2.set_parallel(true)
	tween2.tween_property(image_display, "modulate", Color(1, 1, 1, 0), FADE_DURATION)
	tween2.tween_property(story_label, "modulate", Color(1, 1, 1, 0), FADE_DURATION)
	await tween2.finished
	
	_current_index += 1
	_is_showing = false
	_show_next_image()

func _skip_intro():
	_finish_intro()

func _finish_intro():
	var tree = get_tree()
	
	await tree.create_timer(0.5).timeout
	
	# смена сцены
	tree.change_scene_to_file("res://scenes/main.tscn")

func _start_game():
	if _tree:
		await _tree.process_frame
	
	# смена сцены через сохраненную ссылку
	if _tree:
		_tree.change_scene_to_file("res://scenes/main.tscn")

func _change_to_main():
	if _tree:
		_tree.change_scene_to_file("res://scenes/main.tscn")
	else:
		var tree = _tree
		if tree:
			await tree.process_frame
		_tree.change_scene_to_file("res://scenes/main.tscn")

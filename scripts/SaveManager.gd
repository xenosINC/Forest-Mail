extends Node

var _is_ready: bool = false
var _pending_save: Dictionary = {}

func _ready():

	if not GameManager._save_loaded:
		GameManager.start_new_day()



func _check_sdk() -> bool:
	if not Engine.has_singleton("PlaygamaBridge"):
		push_warning("PlaygamaBridge не найден! Сохранения не будут работать.")
		return false
	return true


# СОХРАНЕНИЕ


func save_game():
	# сохранение текущего прогресса
	if not _check_sdk():
		return
	
	var data = {
		"current_day": GameManager.current_day,
		"score": GameManager.score,
		"reputation": GameManager.reputation,
		"delivered_ids": GameManager.delivered_letter_ids,
		"story_progress": GameManager.story_progress,
		"postponed_letters": GameManager.postponed_letters,
		"letters_sorted_today": GameManager.letters_sorted_today,
		"max_letters_per_day": GameManager.max_letters_per_day,
		"active_recipients": GameManager.active_recipients
	}
	
	var json_data = JSON.stringify(data)
	var bridge = Engine.get_singleton("PlaygamaBridge")
	
	if bridge.has_method("storage_set"):
		bridge.storage_set("game_save", json_data)
		
	else:
		_save_local(data)

func _save_local(data: Dictionary):

	if OS.has_feature("web"):
		_save_to_local_storage(data)
		return
	
	var file = FileAccess.open("user://save_game.json", FileAccess.WRITE)
	if file:
		file.store_string(JSON.stringify(data))
		file.close()
		
func _save_to_local_storage(data: Dictionary):
	var json_str = var_to_str(data)
	JavaScriptBridge.eval("localStorage.setItem('forest_mail_save', '" + json_str.replace("'", "\\'") + "');")

# ЗАГРУЗКА


func load_game():
	"""Загружает прогресс"""
	if not _check_sdk():
	#	_load_local()
		return
	
	var bridge = Engine.get_singleton("PlaygamaBridge")
	
	if bridge.has_method("storage_get"):
		
		bridge.storage_get("game_save", _on_data_loaded)
	else:
		_load_local()

func _on_data_loaded(data: String):
	"""Коллбэк после загрузки данных из облака"""
	if data == "" or data == "null":
		
		return
	
	var dict = JSON.parse_string(data)
	if dict:
		_apply_loaded_data(dict)
		

func _load_local():
	print("📂 Загрузка отключена для теста")
	return
	#var result = JavaScriptBridge.eval("localStorage.getItem('forest_mail_save');")
	#if result and result != "null" and result != "":
		#var dict = str_to_var(str(result))
		#if dict:
			#_apply_loaded_data(dict)


func _apply_loaded_data(data: Dictionary):

	"""Применяет загруженные данные к GameManager"""
	GameManager._save_loaded = true
	GameManager.current_day = data.get("current_day", 1)
	GameManager.score = data.get("score", 0)
	GameManager.reputation = data.get("reputation", 100.0)
	GameManager.story_progress = data.get("story_progress", {})
	GameManager.postponed_letters = data.get("postponed_letters", [])
	GameManager.letters_sorted_today = data.get("letters_sorted_today", 0)
	GameManager.max_letters_per_day = data.get("max_letters_per_day", 10)
	GameManager.active_recipients = data.get("active_recipients", [])

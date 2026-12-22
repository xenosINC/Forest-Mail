extends Node

var _interstitial_cooldown: int = 0  # дней с последнего показа
var _last_ad_day: int = -5  # раз в 5 дней

func _ready():
	pass


# межстраничная реклама

func show_interstitial():
	if not _can_show_interstitial():
		return
	
	# остановка игры перед рекламой
	_gameplay_stop()
	
	if not _can_show_interstitial():
		return
	
	if not Engine.has_singleton("PlaygamaBridge"):
		return
	
	var bridge = Engine.get_singleton("PlaygamaBridge")
	
	if bridge.has_method("show_interstitial"):
		bridge.show_interstitial()
		_last_ad_day = GameManager.current_day
		
	# старт игры после рекламы
	_gameplay_start()

func _can_show_interstitial() -> bool:
	if GameManager.current_day <= 1:
		return false
	
	# реклама раз в 3 дня
	return (GameManager.current_day - _last_ad_day) >= 5

# за вознаграждение

#signal rewarded_ready
signal rewarded_completed

func show_rewarded():
	if not Engine.has_singleton("PlaygamaBridge"):
		rewarded_completed.emit()
		return
	
	var bridge = Engine.get_singleton("PlaygamaBridge")
	
	if bridge.has_method("show_rewarded"):
		bridge.show_rewarded()
	else:
		rewarded_completed.emit()


func _on_rewarded_completed():

	_gameplay_start()
	rewarded_completed.emit()

func _gameplay_stop():
	if Engine.has_singleton("PlaygamaBridge"):
		var bridge = Engine.get_singleton("PlaygamaBridge")
		if bridge.has_method("gameplay_stop"):
			bridge.gameplay_stop()

func _gameplay_start():
	if Engine.has_singleton("PlaygamaBridge"):
		var bridge = Engine.get_singleton("PlaygamaBridge")
		if bridge.has_method("gameplay_start"):
			bridge.gameplay_start()
			

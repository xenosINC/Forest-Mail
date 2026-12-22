extends Node

# музыка
var music_player: AudioStreamPlayer

#var day_music = preload("res://assets/sounds/ForestMialSoundMain2.mp3") 
#var night_music = preload("res://assets/sounds/ForestMialSoundMain.mp3")

# звуки окружения ветер/ночь
var ambient_player: AudioStreamPlayer


# звуки окружения
var wind_player: AudioStreamPlayer
var night_ambient_player: AudioStreamPlayer
# звуковые эффекты
var sfx_players: Array[AudioStreamPlayer] = []

func _ready():
	music_player = AudioStreamPlayer.new()
	music_player.bus = "Music"
	add_child(music_player)
	
	ambient_player = AudioStreamPlayer.new()
	ambient_player.bus = "SFX"
	add_child(ambient_player)
	
	for i in range(6):
		var player = AudioStreamPlayer.new()
		player.bus = "SFX"
		add_child(player)
		sfx_players.append(player)
		
	get_tree().root.focus_entered.connect(_on_focus_in)
	get_tree().root.focus_exited.connect(_on_focus_out)


func _on_focus_in():
	AudioServer.set_bus_mute(0, false)

func _on_focus_out():
	AudioServer.set_bus_mute(0, true)
	
# звуки окружения

func play_ambient(stream: AudioStream, volume_db: float = -5.0):
	if not stream:
		return
	ambient_player.stream = stream
	ambient_player.volume_db = volume_db
	ambient_player.play()

func crossfade_ambient(new_stream: AudioStream, duration: float = 1.5, target_volume: float = -5.0):
	var tween = create_tween()
	
	if ambient_player.playing:
		# убавляется
		tween.tween_property(ambient_player, "volume_db", -40.0, duration)
		tween.tween_callback(func():
			ambient_player.stop()
			ambient_player.stream = new_stream
			ambient_player.volume_db = -40.0
			ambient_player.play()
			# появляется
			var tween2 = create_tween()
			tween2.tween_property(ambient_player, "volume_db", target_volume, duration)
		)
	else:
		ambient_player.stream = new_stream
		ambient_player.volume_db = -40.0
		ambient_player.play()
		var tween2 = create_tween()
		tween2.tween_property(ambient_player, "volume_db", target_volume, duration)

# SFX

func _get_free_player() -> AudioStreamPlayer:
	for player in sfx_players:
		if not player.playing:
			return player
	return sfx_players[0]
	
func play_sfx(sound_stream: AudioStream, volume_db: float = 0.0, pitch: float = 1.0):
	if not sound_stream:
		return
	
	var player = _get_free_player()
	player.stream = sound_stream
	player.volume_db = volume_db
	player.pitch_scale = pitch
	player.play()

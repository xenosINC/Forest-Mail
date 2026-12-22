# scripts/BackgroundManager.gd
#extends CanvasLayer
#

#@onready var sky := $Sky2
#@onready var trees := $Forest
#@onready var bushes := $Bushes/bush2
#@onready var bushes2 := $Bushes/bush1
#@onready var ground := $Ground2
#

# anchor_y: 0.0 = верх, 0.5 = центр, 1.0 = низ
#@export var sky_anchor_y := 0.0
#@export var trees_anchor_y := 0.5
#@export var bushes_anchor_y := 0.5
#@export var ground_anchor_y := 1.0
#
#func _ready():
	#layer = -10
	#_adapt_all()
	#get_tree().root.size_changed.connect(_adapt_all)
#
#func _adapt_all():
#	var screen_size = get_viewport().get_visible_rect().size
	#
	#_adapt_sprite(sky)     
	#_adapt_sprite(trees) 
	#_adapt_sprite(bushes)
	#_adapt_sprite(ground)
#
#func _adapt_sprite(sprite: Sprite2D):
	#if not sprite or not sprite.texture:
		#return
	#
	#var _tex_size = Vector2(sprite.texture.get_size())
	#
#	if cover:
		
#		var scale_factor = max(screen.x / tex_size.x, screen.y / tex_size.y)
#		sprite.scale = Vector2(scale_factor, scale_factor)
#	else:
		
#		var scale_factor = screen.x / tex_size.x
#		sprite.scale = Vector2(scale_factor, scale_factor)
	
	
#	sprite.centered = true
#	var scaled_height = tex_size.y * sprite.scale.y
#	sprite.position.x = screen.x / 2.0
#	sprite.position.y = screen.y * anchor_y - scaled_height * (anchor_y - 0.5)

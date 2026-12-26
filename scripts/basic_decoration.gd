extends Sprite2D

@export var possible_textures: Array[Texture] = []

func _ready() -> void:
	texture = possible_textures[randi() % possible_textures.size()]
	flip_h = randf() > 0.5
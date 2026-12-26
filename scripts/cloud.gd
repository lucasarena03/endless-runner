extends Sprite2D

const possible_textures = [
	"res://assets/environment/cloud_large.png",
	"res://assets/environment/cloud_med.png",
	"res://assets/environment/cloud_small.png"
]

var speed: float = 10.0

func _ready() -> void:
	texture = load(possible_textures[randi() % possible_textures.size()])
	global_position = Vector2(randf_range(0, get_viewport_rect().size.x), randf_range(0, get_viewport_rect().size.y - 256))
	speed = randf_range(65.0, 120.0)
	flip_h = randf() > 0.5


func _process(delta) -> void:
	global_position.x -= speed * delta
	if global_position.x < -texture.get_width():
		texture = load(possible_textures[randi() % possible_textures.size()])
		global_position = Vector2(get_viewport_rect().size.x + 32, randf_range(0, get_viewport_rect().size.y - 256))
		speed = randf_range(65.0, 120.0)
		flip_h = randf() > 0.5
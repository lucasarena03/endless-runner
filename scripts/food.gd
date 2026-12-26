extends Area2D

@onready var sprite = $Sprite2D

func _ready() -> void:
	var sprite_height = sprite.texture.get_height()
	var sprite_y = (randi() % int(sprite_height / sprite.texture.get_width())) * sprite.texture.get_width()
	sprite.region_rect.position.y = sprite_y


func _on_body_entered(body:Node2D) -> void:
	if body is Player:
		queue_free.call_deferred()
		body.heal()

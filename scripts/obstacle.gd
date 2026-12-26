class_name Obstacle extends Area2D

signal hit_player

func _ready() -> void:
	pass


func _process(delta) -> void:
	if position.x < -256:
		queue_free.call_deferred()


func _on_body_entered(body:Node2D) -> void:
	if body is Player:
		hit_player.emit()

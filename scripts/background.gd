extends CanvasLayer

const cloud = preload("res://scenes/cloud.tscn")

func _ready() -> void:
	for i in range(12):
		var cloud_instance = cloud.instantiate()
		add_child(cloud_instance)
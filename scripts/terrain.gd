class_name Terrain extends StaticBody2D

const grass_template = preload("res://scenes/grass.tscn")
const tree_template = preload("res://scenes/tree.tscn")

const boulder_template = preload("res://scenes/boulder.tscn")
const rock_template = preload("res://scenes/rock.tscn")
const log_template = preload("res://scenes/log.tscn")
const slime_template = preload("res://scenes/slime.tscn")
const bird_template = preload("res://scenes/bird.tscn")
const food_template = preload("res://scenes/food.tscn")

var game
@onready var grass = %Grass
@onready var dirt = %Dirt
@onready var collision_polygon = %CollisionPolygon2D

var other_terrain

var elevation: float
var start_height: int
var end_height: int

func _ready() -> void:
	game = get_tree().get_root().get_node("Game")


func _process(delta) -> void:
	if global_position.x < -get_viewport_rect().size.x * 1.5:
		generate()
		global_position.x = other_terrain.global_position.x + floor(get_viewport_rect().size.x * 1.5) - 2
		global_position.y = other_terrain.global_position.y - (other_terrain.end_height - start_height)
		add_obstacles()
		return


func generate(max_elevation: float = 20.0) -> void:
	# need to create a collision polygon and then draw it
	var width: int = get_viewport_rect().size.x * 1.5
	var screen_height = get_viewport_rect().size.y
	start_height = 256 + randi_range(64, 224)
	elevation = randf() * max_elevation
	end_height = start_height + tan(deg_to_rad(elevation)) * width
	var dirt_points: PackedVector2Array = [
		Vector2(0, 0),
		Vector2(0, start_height - 16),
		Vector2(width, end_height - 16),
		Vector2(width, 0),
	]
	var grass_points: PackedVector2Array = [
		Vector2(0, start_height - 16),
		Vector2(0, start_height),
		Vector2(width, end_height),
		Vector2(width, end_height - 16),
	]
	scale.y = -1
	collision_polygon.polygon = [
		Vector2(0, 0),
		Vector2(0, start_height),
		Vector2(width, end_height),
		Vector2(width, 0),
	]
	dirt.polygon = dirt_points
	grass.polygon = grass_points
	queue_redraw.call_deferred()


func add_obstacles() -> void:
	var width: int = get_viewport_rect().size.x * 1.5

	var obstacle_positions = []
	for i in range(width / 64 - 4):
		obstacle_positions.append((i + 2) * 64)
	var tree_positions = obstacle_positions.duplicate()
	var food_positions = obstacle_positions.duplicate()

	var grass_positions = []
	for i in range(width / 32 - 4):
		grass_positions.append((i + 2) * 32)
		
	for i in range(width / 32):
		if randf() < 0.35:
			var horizontal_pos = grass_positions.pop_at(randi() % grass_positions.size())
			var grass = grass_template.instantiate()
			grass.rotation_degrees = -elevation
			game.environment.add_child(grass)
			grass.global_position = global_position + Vector2(horizontal_pos, -start_height - tan(deg_to_rad(elevation)) * horizontal_pos - 8)


	for i in range(width / 64):
		if randf() < 0.2:
			var horizontal_pos = tree_positions.pop_at(randi() % tree_positions.size())
			var tree = tree_template.instantiate()
			tree.rotation_degrees = -elevation
			game.environment.add_child(tree)
			tree.global_position = global_position + Vector2(horizontal_pos, -start_height - tan(deg_to_rad(elevation)) * horizontal_pos - 88)


	if randf() < 0.5:
		var horizontal_pos = food_positions.pop_at(randi() % food_positions.size())
		var food = food_template.instantiate()
		food.rotation_degrees = -elevation
		game.environment.add_child(food)
		var extra_height = randf_range(0, 96)
		food.global_position = global_position + Vector2(horizontal_pos, -start_height - tan(deg_to_rad(elevation)) * horizontal_pos - 16 - extra_height)
	

	spawn_obstacle_types(obstacle_positions, rock_template, 1, 2, 16)
	spawn_obstacle_types(obstacle_positions, log_template, 1, 2, 8)
	spawn_obstacle_types(obstacle_positions, boulder_template, 1, 1, 22)
	spawn_obstacle_types(obstacle_positions, slime_template, 1, 1, 12)
	spawn_obstacle_types(obstacle_positions, bird_template, 1, 2, 128)



func spawn_obstacle_types(obstacle_positions: Array, obstacle_template: PackedScene, min: int, max: int, offset: int) -> Array:
	var obstacles = []
	for i in range(randi_range(min, max)):
		if obstacle_positions.size() == 0:
			break
		var index = randi() % obstacle_positions.size()
		if index > 0:
			var distance_to_space = abs(obstacle_positions[index] - obstacle_positions[index - 1])
			if distance_to_space > 64:
				print("distance: %d" % distance_to_space)
				for j in range(3):
					if index + (j + 1) < obstacle_positions.size():
						obstacle_positions.pop_at(index + (j + 1))
		if index < obstacle_positions.size() - 1:
			if abs(obstacle_positions[index] - obstacle_positions[index + 1]) > 64:
				continue
		var obstacle = obstacle_template.instantiate()
		var horizontal_pos = obstacle_positions.pop_at(index)
		obstacle.rotation_degrees = -elevation
		game.environment.add_child(obstacle)
		obstacle.hit_player.connect(game.hit_player)
		obstacle.global_position = global_position + Vector2(horizontal_pos, -start_height - tan(deg_to_rad(elevation)) * horizontal_pos - offset)
		obstacles.append(obstacle)
		
	return obstacles
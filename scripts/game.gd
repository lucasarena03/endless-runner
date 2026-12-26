extends Node

var player

var environment

var terrain1
var terrain2

@onready var gui = $GUI

var env_speed: float = 140.0
var max_env_speed: float = 300.0
var score: float = 0.0
var had_highscore: bool = false

func hit_player() -> void:
	player.damage()


func _ready() -> void:
	randomize()
	environment = %Environment
	player = %Player
	terrain1 = %Terrain1
	terrain2 = %Terrain2
	terrain1.other_terrain = terrain2
	terrain2.other_terrain = terrain1
	terrain1.generate(10.0)
	terrain2.generate()
	terrain2.add_obstacles()
	player.position.y = terrain1.global_position.y - terrain1.start_height - 48
	gui.update_lives(player.lives)


func _process(delta) -> void:
	if env_speed < max_env_speed:
		env_speed += 1 * delta
	score += 1 * delta
	environment.position.x -= env_speed * delta 
	gui.update_score(score, score > Globals.get_best())
	if score > Globals.get_best():
		Globals.set_best(score)
		had_highscore = true


func _on_player_die() -> void:
	Globals.save_game()
	get_tree().paused = true
	gui.show_end_dialog(score, had_highscore)


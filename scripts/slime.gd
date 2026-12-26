extends "res://scripts/obstacle.gd"

@onready var sprite = $AnimatedSprite2D
@onready var game = get_tree().root.get_node("Game")

const JUMP_VELOCITY = -350.0
const GRAVITY: float = 500

var direction: float = 0
var jumped: bool = false
var velocity: Vector2 = Vector2.ZERO

func _ready():
	direction = -rotation_degrees


func _process(delta) -> void:
	position += velocity * delta
	if sprite.animation == "jump":
		velocity.x += GRAVITY * delta * sin(deg_to_rad(direction))
		velocity.y += GRAVITY * delta * cos(deg_to_rad(direction))


func _on_jump_radius_body_entered(body:Node2D) -> void:
	if body is Player:
		jumped = true
		sprite.play("crouch", 0.57 + game.env_speed / game.max_env_speed)		


func _on_animated_sprite_2d_animation_finished() -> void:
	if sprite.animation == "crouch":
		sprite.play("jump")
		velocity.y = JUMP_VELOCITY * cos(deg_to_rad(direction))
		velocity.x = JUMP_VELOCITY * sin(deg_to_rad(direction))


func _on_body_entered(body:Node2D) -> void:
	super._on_body_entered(body)
	if body is Terrain:
		velocity = Vector2.ZERO
		sprite.play("default")
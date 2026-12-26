class_name Player extends CharacterBody2D

signal lives_changed(lives: int)
signal die

@onready var camera = %Camera2D
@onready var sprite = %AnimatedSprite2D
@onready var immunity_timer = %ImmunityTimer

const SPEED = 300.0
const JUMP_VELOCITY = -300.0
const GRAVITY: float = 500

var direction: float = 0
var jumps: int = 1
var lives: int = 3
var immunity_ticks: int = 0
var camera_shake: float = 0.0

func _ready() -> void:
	pass


func _process(delta) -> void:
	if camera_shake > 0:
		camera.offset = Vector2(randf_range(-camera_shake, camera_shake), randf_range(-camera_shake, camera_shake))
		camera_shake -= 10 * delta
	else:
		camera.offset = Vector2.ZERO


func damage() -> void:
	if immunity_timer.is_stopped():
		lives -= 1
		lives_changed.emit(lives)
		if lives <= 0:
			die.emit()
		immunity_ticks = 10
		immunity_timer.start()
		shake_camera(10.0)


func heal() -> void:
	lives = min(lives + 1, 3)
	lives_changed.emit(lives)


func set_direction(angle: float) -> void:
	direction = angle
	up_direction = Vector2(0, -1).rotated(deg_to_rad(angle))


func shake_camera(amount: float) -> void:
	camera_shake = amount


func _physics_process(delta):
	# Add the gravity.
	if not is_on_floor():
		velocity.x += GRAVITY * delta * sin(deg_to_rad(direction))
		velocity.y += GRAVITY * delta * cos(deg_to_rad(direction))
		if sprite.animation != "jump":
			sprite.play("jump")
	else:
		velocity.x = GRAVITY * delta * sin(deg_to_rad(direction))
		jumps = 1
		if sprite.animation != "run":
			sprite.play("run")
	
	
	position.x = lerp(position.x, 128.0, 0.2)

	rotation_degrees = 0 - direction

	move_and_slide()

	var last_collider = get_last_slide_collision().get_collider() if get_last_slide_collision() else null
	if last_collider is Terrain:
		set_direction(last_collider.elevation)


func _unhandled_input(event) -> void:
	if event is InputEventScreenTouch and event.pressed:
		if jumps > 0:
			velocity.y = JUMP_VELOCITY * cos(deg_to_rad(direction))
			velocity.x = JUMP_VELOCITY * sin(deg_to_rad(direction))
			jumps -= 1


func _on_immunity_timer_timeout() -> void:
	immunity_ticks -= 1
	modulate.a = 0.25 if immunity_ticks % 2 == 0 else 1.0
	if immunity_ticks == 0:
		immunity_timer.stop()
		modulate.a = 1

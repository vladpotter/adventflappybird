extends CharacterBody2D

signal died

const SPEED = 300.0
const gravity = 1500.0
const flapStrength = -500.0
var started = false
var alive = true



func _physics_process(delta: float) -> void:
	if not alive:
		return
	if Input.is_action_just_pressed("jump"):
		velocity.y = flapStrength
		started = true
	if not started:
		return
	velocity.x = SPEED
	velocity.y += gravity * delta
	move_and_slide()
	$Sprite2D.rotation = clampf(velocity.y / 1000.0, -0.5, 0.8)
	if get_slide_collision_count() > 0:
		die()

func die() -> void:
	alive = false
	died.emit()

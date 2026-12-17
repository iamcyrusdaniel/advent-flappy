extends CharacterBody2D

@export var alive = true
const FLOAT_POWER = -35.0
var floating = false

func _physics_process(delta: float) -> void:
	if not alive:
		velocity = Vector2.ZERO
		return
	if not is_on_floor():
		velocity += get_gravity() * 1.2 * delta
	if Input.is_action_just_pressed("jump"):
		floating = true
	if Input.is_action_just_released("jump"):
		floating = false
	if floating:
		velocity.y += FLOAT_POWER
	if velocity.y > 700:
		velocity.y = 700
	rotation = velocity.length()/1500
	move_and_slide()

func _on_area_2d_body_entered(body: Node2D) -> void:
	alive = false

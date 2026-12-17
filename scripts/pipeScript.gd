extends CharacterBody2D

const SPEED = 300.0
@export var target:Node2D

func _physics_process(delta: float) -> void:
	position.x -= SPEED * delta
	move_and_slide()

func _on_collision_shape_2d_child_entered_tree(node: Node) -> void:
	if node == target:
		print("ATTACK")
	print(node, target)

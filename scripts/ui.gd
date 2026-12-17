extends Control
@onready var timer = $Timer
@onready var controller = $Control
@export var player:Node2D
@onready var scoreDisplay = $Label
var score = 0

func _process(delta: float) -> void:
	if player.alive:
		controller.visible = false
	else:
		controller.visible = true

func _on_button_pressed() -> void:
	get_tree().reload_current_scene()

func _on_timer_timeout() -> void:
	if player.alive:
		score += 1
		scoreDisplay.text = str(score)
		timer.start()
	

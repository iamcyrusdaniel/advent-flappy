extends Node2D

@onready var pipeTimer = $pipeTimer
@onready var pipeSet = preload("res://scenes/pipe_holder.tscn")


func _on_pipe_timer_timeout() -> void:
	var pipes = pipeSet.instantiate()
	add_child(pipes)
	pipes.position.y += randi_range(0, 500)
	pipeTimer.start()

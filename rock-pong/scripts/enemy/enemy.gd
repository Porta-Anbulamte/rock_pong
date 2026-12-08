extends CharacterBody2D

var speed = 150
@export var bola = CharacterBody2D

func _physics_process(delta: float) -> void:
	global_position.y = move_toward(global_position.y, bola.global_position.y, speed * delta)

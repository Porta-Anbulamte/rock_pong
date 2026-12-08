extends CharacterBody2D

var speed = 500

func _process(delta: float) -> void:
	global_position.x = 65
	global_position.y = move_toward(global_position.y, get_global_mouse_position().y, speed * delta)
	move_and_collide(velocity * delta)

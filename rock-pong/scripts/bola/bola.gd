extends Node2D

var speed = Vector2(200,200)

func _ready() -> void:
	pass

func _physics_process(delta):
	var colission_info = move_and_collide

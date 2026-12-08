extends Marker2D

@export var bola = CharacterBody2D

func _on_ponto_1_body_entered(body: Node2D) -> void:
	add_child(bola)
	bola.global_position = global_position


func _on_ponto_2_body_entered(body: Node2D) -> void:
	add_child(bola)
	bola.global_position = global_position

extends CharacterBody2D

var vida = 5
var ponto = 0
var speed = Vector2(300,300)

func _ready() -> void:
	velocity = Vector2(200, 200).normalized() * speed

func _process(delta: float) -> void:
	var colision = move_and_collide(velocity * delta)
	if colision:
		velocity = velocity.bounce(colision.get_normal())
		velocity.x *= 1.01
		velocity.y *= 1.01
		print(velocity)

func _on_ponto_1_body_entered(body: Node2D) -> void:
	velocity.x = 300
	velocity.y = 300
	vida -=1
	print(vida)

func _on_ponto_2_body_entered(body: Node2D) -> void:
	velocity.x = 300
	velocity.y = 300
	ponto +=1	

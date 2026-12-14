extends Area2D


@onready var number_origin = $NumberOrigin

var speed: float = 25

func _process(delta):
	position.y += speed * delta

func _on_body_entered(body):
	if "player" in body:
		DisplNum.display_number("+1", number_origin.global_position)
		body.player()
	elif "obstacle" in body:
		DisplNum.display_number("-1", number_origin.global_position)
		body.obstacle()
	queue_free()

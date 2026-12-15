extends Node2D

var slime = preload("res://scene/slime.tscn")
@onready var label = $Contents/Control/Label
var can_spawn: bool = true
var amount: int = 3
var label_text: int = 0
var amount_speed_increase: float = 0

func _process(_delta):
	if can_spawn:
		var nos = randi_range(1,amount)
		for i in range(nos - 1):
			var location: Vector2
			location.x = randi_range($Contents/SpawnPositions/Marker2D.position.x, $Contents/SpawnPositions/Marker2D7.position.x)
			location.y = randi_range($Contents/SpawnPositions/Marker2D2.position.y, $Contents/SpawnPositions/Marker2D7.position.y)
			inst(location)
			if amount < 10 :
				amount += 1
			can_spawn = false
			$Contents/SpawnInterval.start()
			

func inst(pos):
	var instance = slime.instantiate()
	instance.position = pos
	instance.speed += amount_speed_increase
	$Contents/Mobs.add_child(instance)

func _on_timer_timeout():
	can_spawn = true
	amount_speed_increase += 1


func _on_player_points():
	label_text += 1
	label.text = "SCORE  %d" % label_text


func _on_tile_map_obstacle_hit():
	if label_text > 0:
		label_text -= 1
		label.text = "SCORE  %d" % label_text
	else:
		get_tree().quit()

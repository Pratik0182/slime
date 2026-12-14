class_name Main_Menu
extends Control


@export var parallax_speed: Vector2 = Vector2(0.05, 0.05)
@onready var start_button = $MarginContainer/HBoxContainer/VBoxContainer/Start_Button as Button
@onready var exit_button = $MarginContainer/HBoxContainer/VBoxContainer/Exit_Button as Button
@onready var start_level = preload("res://scene/level.tscn")

var parallax_background: ParallaxBackground

func _ready():
	# Get the ParallaxBackground node
	parallax_background = $ParallaxBackground
	start_button.button_down.connect(on_start_pressed)
	exit_button.button_down.connect(on_exit_pressed)
	
	
func _process(_delta):
	# Get the global mouse position
	var mouse_position = get_viewport().get_mouse_position()
	# Calculate the offset based on mouse position
	var offset = mouse_position * parallax_speed
	# Apply the offset to the parallax background
	parallax_background.scroll_offset = offset


func  on_start_pressed() -> void:
	get_tree().change_scene_to_packed(start_level)
	
	
func on_exit_pressed() -> void:
	get_tree().quit()

extends CharacterBody2D
signal points

const speed: float = 700
const gravity: float = 50
const jump_force: int  = -850
var current_dir = "none"
var acceleration:float = 30
var jump_buffer: int = 15
var cayote_time: int = 15

var jump_buffer_counter: int = 0
var cayote_counter: int = 0
var jump_counter: int = 0

var slime = preload("res://scene/slime.tscn")

func  _ready():
	$image.play("idle_front")
	
func player():
	points.emit()

func _physics_process(_delta):
	if is_on_floor():
		cayote_counter = cayote_time
		jump_counter = 0
	if not is_on_floor():
		if cayote_counter > 0:
			cayote_counter -= 1
			
		if jump_buffer_counter > 0 and jump_counter < 1:
			cayote_counter = 1
			jump_counter += 1
			
		velocity.y += gravity
		#if velocity.y > 2500:
			#velocity.y = 2500
	if Input.is_action_pressed("ui_right") and not Input.is_action_pressed("ui_left"):
		current_dir = "right"
		play_anim(1)
		velocity.x += acceleration
	elif Input.is_action_pressed("ui_left") and not Input.is_action_pressed("ui_right"):
		current_dir = "left"
		play_anim(1)
		velocity.x -= acceleration
	elif Input.is_action_pressed("ui_down"):
		current_dir = "down"
		play_anim(0)
		velocity.x = 0
	elif Input.is_action_pressed("ui_up"):
		current_dir = "up"
		play_anim(0)
		velocity.x = 0
	else:
		play_anim(0)
		velocity.x = lerp(velocity.x, float(0), 0.1)
	velocity.x = clamp(velocity.x, -speed, speed)
	if Input.is_action_just_pressed("jump"):
		
		jump_buffer_counter = jump_buffer
	
	if jump_buffer_counter > 0:
		jump_buffer_counter -= 1
	
	if jump_buffer_counter > 0 and cayote_counter > 0:
			velocity.y = jump_force
			jump_buffer_counter = 0
			cayote_counter = 0
	
	if Input.is_action_just_released("jump"):
		if velocity.y < 0:
			velocity.y = 500
	move_and_slide()
	
func play_anim(movement):
	var dir = current_dir
	var anim = $image
	
	if dir == "right":
		anim.flip_h = false
		if movement == 1:
			anim.play("walk_side")
		elif movement == 0:
			anim.play("idle_side")

	if dir == "left":
		anim.flip_h = true
		if movement == 1:
			anim.play("walk_side")
		elif movement == 0:
			anim.play("idle_side")

	if dir == "down":
		anim.play("idle_front")
		
	if dir == "up":
		anim.play("idle_back")

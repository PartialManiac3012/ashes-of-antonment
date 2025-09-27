extends CharacterBody2D

@export var speed: float = 300.0
@export var jump_force: float = -600.0
var gravity = 20

@onready var anim = $AnimatedSprite2D

func _physics_process(delta):
	# Horizontal movement
	if Input.is_action_pressed("ui_right"):
		velocity.x = speed
		anim.play("run")
		anim.flip_h = false
	elif Input.is_action_pressed("ui_left"):
		velocity.x = -speed
		anim.play("run")
		anim.flip_h = true
	else:
		velocity.x = 0
		anim.play("idle")

	# Jump
	if Input.is_action_just_pressed("ui_up") and is_on_floor():
		velocity.y = jump_force
		anim.play("jump")

	# Apply gravity
	velocity.y += gravity
	move_and_slide()

	# Death condition: agar player screen ke bahar gir jaye
	if position.y > 550:
		die()

# ------------------------
# Death function
# ------------------------
func die():
	get_tree().change_scene_to_file("res://scenes/EndScreen.tscn")

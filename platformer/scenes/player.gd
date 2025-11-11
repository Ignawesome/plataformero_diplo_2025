class_name Player
extends CharacterBody2D

@export var SPEED = 100.0
@export var JUMP_VELOCITY = -200.0

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

@onready var jump: AudioStreamPlayer = $Jump
@onready var death: AudioStreamPlayer = $Death

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		jump.play()

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	
	if direction:
		sprite.play("default")
		velocity.x = direction * SPEED
		
		if direction > 0:
			sprite.flip_h = false
		
		elif direction < 0:
			sprite.flip_h = true
			
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()


func kill():
	_on_player_death()


func _on_player_death():
	death.play()
	await death.finished
	get_tree().reload_current_scene()

extends Node2D

@export var active: bool = true
@export var speed: float = 1
@export_range(-1, 1, 2) var direction: int = 1

func _physics_process(delta: float) -> void:
	if not active: return
	
	rotate(speed * delta * direction)

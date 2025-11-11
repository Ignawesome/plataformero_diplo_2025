extends Area2D

@export_file("*.tscn") var next_scene_path: String


func _on_body_entered(_body: Player) -> void:
	assert(next_scene_path, "Missing scene path.")
	get_tree().change_scene_to_file(next_scene_path)

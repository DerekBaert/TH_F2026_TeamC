extends Button

func _on_pressed() -> void:
	await get_tree().create_timer(.7).timeout
	get_tree().change_scene_to_file("res://Nodes/node.tscn")

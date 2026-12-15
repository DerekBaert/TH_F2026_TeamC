extends Button

func _on_pressed() -> void:
	$AudioStreamPlayer2D.play()
	await get_tree().create_timer(.5).timeout
	get_tree().change_scene_to_file("res://title_screen.tscn")

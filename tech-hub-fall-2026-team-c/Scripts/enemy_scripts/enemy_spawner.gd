extends Path2D

@export var enemy_scene: PackedScene
# Called when the node enters the scene tree for the first time.



func _on_enemy_timer_timeout() -> void:
	
	var enemy = enemy_scene.instantiate()
	
	$enemy_spawn_location.progress_ratio = randf()
	
	enemy.position = $enemy_spawn_location.position

	add_child(enemy)

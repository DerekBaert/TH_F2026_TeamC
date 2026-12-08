extends PathFollow2D

@export var enemy_scene: PackedScene
# Called when the node enters the scene tree for the first time.



func _on_enemy_timer_timeout() -> void:
	var enemy = enemy_scene.instantiate()
	
	progress_ratio = randf()

	enemy.position = position
	
	add_child(enemy)

extends Node
@export var max_health = 10
var current_health = max_health
signal enemy_died
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func take_damage(damage):
	current_health -= damage
	if(current_health < 1):
		print("enemy die")
		enemy_died.emit
		$"Enemy".queue_free()
	else:
		print("enemy health =", current_health)

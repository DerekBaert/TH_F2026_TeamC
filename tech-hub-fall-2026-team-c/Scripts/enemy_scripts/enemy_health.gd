extends Node
@export var max_health = 10
var current_health = max_health
signal enemy_died

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	NodeRefs.enemy_health_ref = self
	NodeRefs.enemy_take_damage.connect(enemy_take_damage)

func enemy_take_damage(damage):
	current_health -= damage
	if(current_health < 1):
		print("enemy die")
		NodeRefs.enemy_died.emit()
		enemy_died.emit()
	else:
		print("enemy health =", current_health)

extends Timer
@export var enemies_to_spawn = 5
var enemies_spawned = 0
@export var spawn_rate = 1.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	wait_time = spawn_rate

func _process(delta: float) -> void:
	if(enemies_spawned >= enemies_to_spawn):
		pass



func _on_timeout() -> void:
	enemies_spawned += 1
	if(enemies_spawned >= enemies_to_spawn):
		paused = true

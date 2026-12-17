extends Timer
@export var enemies_to_spawn = 5
var enemies_spawned = 0
@export var spawn_rate = 1.0
#var enemy = NodeRefs.enemy_health_ref
var enemies_dead = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	wait_time = spawn_rate
	NodeRefs.enemy_died.connect(_enemies_dead)


func _enemies_dead(_enemies_dead):
	enemies_dead += 1

func _process(_delta: float) -> void:
	if(enemies_spawned >= enemies_to_spawn and enemies_dead >= enemies_to_spawn):
		enemies_spawned = 0
		enemies_to_spawn += 1
		enemies_dead = 0
		paused = false



func _on_timeout() -> void:
	enemies_spawned += 1
	if(enemies_spawned >= enemies_to_spawn):
		paused = true

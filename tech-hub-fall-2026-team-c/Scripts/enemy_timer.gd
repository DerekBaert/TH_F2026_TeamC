extends Timer
@export var enemies_spawned = 20
@export var spawn_rate = 1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	wait_time = spawn_rate

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

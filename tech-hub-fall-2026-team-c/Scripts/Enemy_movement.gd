extends RigidBody2D

var move : Vector2
@export var speed = 400
var player
var speed_cap: Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	NodeRefs.enemy_ref = self
	lock_rotation = true
	speed_cap.x = 600
	speed_cap.y = 600
	await get_tree().create_timer(.1).timeout 
	player = NodeRefs.player_ref


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(player):
		if(abs(linear_velocity) < speed_cap):
			move = player.position - position
			move = move.normalized()
			linear_velocity += ((move * speed) * delta)

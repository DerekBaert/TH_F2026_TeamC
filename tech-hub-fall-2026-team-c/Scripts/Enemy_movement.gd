extends CharacterBody2D

var move : Vector2
@export var speed = 400
@onready var player = NodeRefs.player_ref
var dist_to_player: Vector2
#var speed_cap: Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	NodeRefs.enemy_ref = self
	dist_to_player.x = 10
	dist_to_player.y = 10

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if(player):
		move = (player.global_position-global_position).normalized()
		velocity = lerp(velocity, move * speed, 8.5 * delta)
		move_and_slide()

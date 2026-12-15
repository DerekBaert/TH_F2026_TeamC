extends CharacterBody2D

var move : Vector2
@export var speed = 400
@onready var player = NodeRefs.player_ref
var walk = true
#var speed_cap: Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	NodeRefs.enemy_ref = self

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if(walk):
		if(player):
			move = (player.global_position-global_position).normalized()
			velocity = lerp(velocity, move * speed, 8.5 * delta)
			move_and_slide()

func dont_walk():
	walk = false
	
func do_walk():
	walk = true

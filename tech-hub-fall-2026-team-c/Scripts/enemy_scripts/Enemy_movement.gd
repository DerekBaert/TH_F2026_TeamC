extends CharacterBody2D

var move : Vector2
@export var min_speed = 300.0
@export var max_speed = 500.0
@onready var player = NodeRefs.player_ref
var walk = true
var random_num 
@export var rand_speed = true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	NodeRefs.enemy_ref = self
	if(rand_speed):
		random_num = randf_range(min_speed,max_speed)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if(walk):
		if(player):
			move = (player.global_position-global_position).normalized()
			velocity = (lerp(velocity, move * random_num, 8.5 * delta)) + Vector2((randf_range(-100,100)),(randf_range(-100,100)))
			move_and_slide()

func dont_walk():
	walk = false
	
func do_walk():
	walk = true

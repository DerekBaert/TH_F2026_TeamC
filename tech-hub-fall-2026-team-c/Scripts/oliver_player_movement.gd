extends CharacterBody2D

@export var speed : int

func _ready():
	speed = 500
	NodeRefs.player_ref = self

func get_input():
	var input_direction = Input.get_vector("left", "right", "up", "down")
	$AudioStreamPlayer2D.play()
	velocity = input_direction * speed

func _physics_process(_delta):
	get_input()
	move_and_slide()

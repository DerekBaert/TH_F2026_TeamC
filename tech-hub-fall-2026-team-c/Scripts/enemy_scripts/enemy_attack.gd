extends Node
@export var attack = 10
@export var speed = 1.5
var time = 0
var in_area = false 
@onready var health = NodeRefs.health_ref
@onready var player = NodeRefs.player_ref
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(in_area):
		time += delta
		if(time >= speed):
			time = 0
			health.take_damage(attack)
	else:
		time = 0 


func _on_body_entered(body: CharacterBody2D) -> void:
	if(body.name == "Player"):
		in_area = true
		$"..".dont_walk()

func _on_body_exited(body: CharacterBody2D) -> void:
	if(body.name == "Player"):
		in_area = false
		time = 0
		$"..".do_walk()

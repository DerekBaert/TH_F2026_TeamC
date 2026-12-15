extends Node2D

var max_stamina = 100
var current_stamina

func _ready() -> void:
	current_stamina = max_stamina

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("sprint"):
		print(current_stamina)
		current_stamina -= 10 

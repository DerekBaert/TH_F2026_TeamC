extends CharacterBody2D

@onready var _animated_sprite = $"Magic Sprites"
var speed = 1000 # Projectile speed
var projectile_shot = false
var current_mouse_pos = Vector2.ZERO
var offscreen
var animation_played = false


func _physics_process(_delta):
	move_and_slide()
	offscreen = (Vector2(-10000, -10000))
	if Input.is_action_just_pressed("Projectile") and projectile_shot == false:
		$AudioStreamPlayer2D.play()
		position = $"../Player".position
		projectile_shot = true
		velocity = ((get_global_mouse_position()) - $"../Player".position).normalized() * speed
		current_mouse_pos = (get_global_mouse_position())
	if projectile_shot == false:
		_animated_sprite.play("fire_throw")
		position = offscreen
	if (current_mouse_pos - position).length() < 10 and animation_played == false:
		fireball_animation()
		animation_played = true

func fireball_animation():
	velocity = Vector2.ZERO
	_animated_sprite.play("fire_explode")
	await get_tree().create_timer(0.5).timeout
	projectile_shot = false
	position = offscreen
	animation_played = false

func hit():
	fireball_animation()
	animation_played = true
	NodeRefs.enemy_take_damage.emit(5)

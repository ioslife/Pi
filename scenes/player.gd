extends CharacterBody2D

const SPEED = 300.0
var direction: String = "front"

func _physics_process(delta: float) -> void:
	var velocity = Vector2.ZERO

	if Input.is_action_pressed("move_right"):
		direction = "right"
		velocity.x += 1
	if Input.is_action_pressed("move_left"):
		direction = "left"
		velocity.x -= 1
	if Input.is_action_pressed("move_down"):
		direction = "front"
		velocity.y += 1
	if Input.is_action_pressed("move_up"):
		direction = "back"
		velocity.y -= 1

	if velocity.length() > 0:
		velocity = velocity.normalized() * SPEED
		
	_update_animation(direction)

	move_and_slide()

func _update_animation(direction: String):
		$AnimatedSprite2D.play("idle-"+direction)

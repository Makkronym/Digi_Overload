extends Area2D

# @export = can viwe in Inspector 
@export var speed = 1.5



# Called every frame
# keys are configured in the  project > input map
# Vector2.ZERO is players movement vector
func _physics_process(delta):
	var velocity = Vector2.ZERO
	if Input.is_action_pressed("go_right"):
		$AnimatedSprite2D.flip_h = false
		velocity.x = 1
	if Input.is_action_pressed("go_left"):
		$AnimatedSprite2D.flip_h = true
		velocity.x = -1
	if Input.is_action_pressed("go_up"):
		velocity.y = -1
	if Input.is_action_pressed("go_down"):
		velocity.y = 1
	
	
# Checks is the player moves
	if velocity.length() > 0:
		position += velocity.normalized() * speed
		$AnimatedSprite2D.play()
	else:
		$AnimatedSprite2D.stop()

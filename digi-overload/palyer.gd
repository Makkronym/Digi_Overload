extends Area2D

# @export = can viwe in Inspector 
@export var speed = 20 
var screen_size


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_size = get_viewport_rect().size



# Called every frame
# keys are configured in the  project > input map
# Vector2.ZERO is players movement vector
func _process(delta):
	var velocity = Vector2.ZERO
	if Input.is_action_pressed("go_right"):
		velocity.x += 1
	if Input.is_action_pressed("go_left"):
		velocity.x -= 1
	if Input.is_action_pressed("go_up"):
		velocity.y += 1
	if Input.is_action_pressed("go_down"):
		velocity.y -= 1

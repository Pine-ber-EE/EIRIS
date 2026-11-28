extends CharacterBody2D

var jump = false
var time = dist_calc(100)
var timer = 0
const SPEED = 100.0
const JUMP_VELOCITY = -300.0
var gravity = 0.5
var playery = 0
var playerx = 0


func _physics_process(delta: float) -> void:
	print(jump)
	print(timer)
	var time = dist_calc(playery-position.y)
	timer = timer+delta
	# Handle jump.
	if not is_on_floor():
		velocity += get_gravity() * delta * gravity
	if jump == false && timer > time:
		print("hi")
		jump = true
		$AnimatedSprite2D.play("default")
		timer = 0
	if jump==true:
		velocity.y = JUMP_VELOCITY
		jump = false

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction = playerx-position.x
	if direction>20:
		velocity.x = SPEED
	elif direction<-20:
		velocity.x = -SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_collide(velocity * delta)
	
	
func dist_calc(num: float):
	return 1/(1-exp(-num))+1

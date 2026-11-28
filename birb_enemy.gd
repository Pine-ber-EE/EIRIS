extends CharacterBody2D

var jump = false
var time = dist_calc(100)
var pasttime = dist_calc(10)
var timer = 0
const SPEED = 100.0
const JUMP_VELOCITY = -300.0
var gravity = 0.5
var playery = 0
var playerx = 0


func _physics_process(delta: float) -> void:
	var time = dist_calc(playery-position.y)
	timer = timer+delta
	#print(velocity.y)
	# Handle jump.
	if is_on_floor():
		#print("yes")
		$AnimatedSprite2D.play("idle")
	if not is_on_floor():
		velocity += get_gravity() * delta * gravity
	if not is_on_floor():
		if jump == false && timer > pasttime:
			#print("hi")
			jump = true
			$AnimatedSprite2D.play("default")
			timer = 0
			pasttime = time
		if jump==true:
			velocity.y = JUMP_VELOCITY
			jump = false
			
		
		var direction = playerx-position.x
		if direction>114:
			velocity.x = SPEED
		elif direction<106:
			velocity.x = -SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
	elif is_on_floor() :
		if playery-position.y<50:
			print("hm"+str(playery-position.y))
			if jump == false && timer > pasttime:
				#print("hi")
				jump = true
				$AnimatedSprite2D.play("default")
				timer = 0
				pasttime = time
			if jump==true:
				velocity.y = JUMP_VELOCITY
				jump = false
		velocity.x = 0
			
	else:
			velocity.x = move_toward(velocity.x, 0, SPEED)

		# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	

	move_and_slide()
	
	
func dist_calc(num: float):
	return 1/(1-exp(-num))+1

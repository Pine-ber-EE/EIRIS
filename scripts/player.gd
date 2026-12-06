extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -920.0
const gravity = 2

var c_timer = 0
var animation = ""

#for the land animation
var lastFrameUp = 0
var lastVelocity = 0

#which direction was pressed last
var lastDirection = "right"

#misc timers
var idleTimer = 0
var jumpTimer = 1
var landTimer = 0

var start = 0
var sit = 1

#minor vars for minor things
var beginjump = 4


func _physics_process(delta: float) -> void:
	if start:
		if sit:
			$AnimatedSprite2D.animation ="sitting"
			if Input.is_action_just_pressed("jump"):
				sit = 0
		else:
			var m = 0 #m stands for if the player can move
			if abs(position.x)<15:
				if  abs(position.y)<15:
					m = 1
			move(delta, m)
		
		
	else:
		velocity.x=0
		velocity.y=0
		position.y=0
		position.x=0
		$CollisionShape2D.set_deferred("disabled", true)

	
	
	#print(jumpTimer)
	
func anim(sit:float):
	if sit:
		$AnimatedSprite2D.animation ="sitting"
	else:
		$AnimatedSprite2D.pause()
		if animation == "jump":
			if jumpTimer < 0.1:
				$AnimatedSprite2D.animation ="jump"
			else:
				$AnimatedSprite2D.animation ="jump"
				if lastDirection == "left":
					if velocity.y<0:
						$AnimatedSprite2D.frame = 2
					elif velocity.y<300:
						$AnimatedSprite2D.frame = 6
					elif velocity.y<900:
						$AnimatedSprite2D.frame = 8
					else:
						$AnimatedSprite2D.frame = 4
				if lastDirection == "right":
					if velocity.y<0:
						$AnimatedSprite2D.frame = 1
					elif velocity.y<300:
						$AnimatedSprite2D.frame = 5
					elif velocity.y<900:
						$AnimatedSprite2D.frame = 7
					else:
						$AnimatedSprite2D.frame = 3
				
		elif landTimer < 0.1:
			$AnimatedSprite2D.animation ="jump"
			$AnimatedSprite2D.frame = 0
		elif velocity.x<-5 && jumpTimer > 0.2:
			$AnimatedSprite2D.play("left")
		elif velocity.x>5 && jumpTimer > 0.2:
			$AnimatedSprite2D.play("right")
		else:
			$AnimatedSprite2D.animation="still(placeholder)"
		
func move(delta: float, sit: int):
	$CollisionShape2D.set_deferred("disabled", false)
		#print(lastVelocity)
		
		# Add the gravity.
	if $AnimatedSprite2D.animation == "jump":
		if $AnimatedSprite2D.frame ==1:
			$AnimatedSprite2D.pause()
	#print($AnimatedSprite2D.animation)
	
	#timers:
	jumpTimer = jumpTimer + delta
	landTimer = landTimer + delta
	if is_on_floor():
		idleTimer = idleTimer+delta
		if lastFrameUp == 1 && lastVelocity > 600:
			landTimer = 0
	
	if is_on_floor():
		c_timer = 0.18
	else:
		if c_timer < 0:
			c_timer = 0
		else:
			#print(c_timer)
			c_timer -= delta
	if is_on_floor() or c_timer > 0:
		animation = "still(placeholder)"
		if idleTimer>0.5:
			$AnimatedSprite2D.play("idle")
		else:
			anim(sit)
	else:
		animation = "jump"
		anim(sit)
	
	#print(idleTimer)
	
	if not is_on_floor():
		lastFrameUp = 1
		idleTimer=0
		velocity += get_gravity() * delta * gravity
	else:
		lastFrameUp = 0
	
	lastVelocity=velocity.y
	# Handle jump.
	if Input.is_action_just_pressed("jump") and c_timer > 0:
		c_timer = 0
		idleTimer=0
		jumpTimer=0
		velocity.y = JUMP_VELOCITY
	
	if Input.is_action_just_pressed("ui_left"):
		lastDirection="left"
	if Input.is_action_just_pressed("ui_right"):
		lastDirection="right"
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		idleTimer=0
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	move_and_slide()

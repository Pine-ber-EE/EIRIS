extends CharacterBody2D


const SPEED = 65.0
const JUMP_VELOCITY = -400.0


func _physics_process(delta: float) -> void:
	velocity.y = 0
	var direction := Input.get_axis("ui_left", "ui_right")
	#print(position.x)
	if direction:
		#print("direction")
		if position.x<222 && position.x>-222:
			velocity.x = direction * SPEED
		else:
			velocity.x = 0
	#
	else:
		#print("yes")
		if position.x>0:
			velocity.x = 2*-SPEED
		elif position.x<0:
			velocity.x = 2*SPEED
		#else:
			#print("yeaa")
			#velocity.x = 0
	move_and_slide()
	# Get the input direction and handle the movement/deceleration.

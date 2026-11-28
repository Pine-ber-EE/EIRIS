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
		if position.x>0.1:
			velocity.x = 4*dist_calc(position.x)*-SPEED
		elif position.x<-0.1:
			velocity.x = 4*dist_calc(position.x)*SPEED
		#else:
			#print("yeaa")
			#velocity.x = 0
	move_and_slide()
	# Get the input direction and handle the movement/deceleration.
	
func dist_calc(num: float):
	#print(num)
	#print( 2/(1+exp(-abs(0.01*num)))-1 )
	return 2/(1+exp(-abs(0.01*num)))-1	

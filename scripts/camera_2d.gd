extends Camera2D

var mx
var my
var start = false
var follow = false
var sy = -15800
var scroll = false
var offsetx: int = 0
var offsety: int = 0
var shaketimer = 5
var shakeamt = 0


func _process(delta: float) -> void:
	shaketimer = delta*20+shaketimer
	if start:
		follow = true
	mx = 0
	my = 0
	if start:
		position.x = 25*dist_calc(mx) + offsetx
		position.y = 25*dist_calc(my) + offsety
	elif scroll:
		sy = sy-100*dist_calc(position.y)
		position.y=offsety+sy
	else:
		position.y = offsety-15800
		position.x = offsetx+0
	
	shake_helper(shakeamt)
	
func dist_calc(num: float):
	return 2/(1+exp(-0.01*num))-1	

func shake(a: int):
	shaketimer = 0
	shakeamt = a

func shake_helper(a: int):
	if shaketimer < 1:
		offsetx = shake_rand(a)
		offsety = shake_rand(a)
	elif shaketimer < 2:
		@warning_ignore("narrowing_conversion")
		offsetx = shake_rand(a/1.2)
		@warning_ignore("narrowing_conversion")
		offsety = shake_rand(a/1.2)
	elif shaketimer < 3:
		@warning_ignore("narrowing_conversion")
		offsetx = shake_rand(a/1.5)
		@warning_ignore("narrowing_conversion")
		offsety = shake_rand(a/1.5)
	elif shaketimer < 4:
		@warning_ignore("integer_division")
		offsetx = shake_rand(a/2)
		@warning_ignore("integer_division")
		offsety = shake_rand(a/2)
	else:
		offsetx = 0
		offsety = 0

func shake_rand(a: int):
	@warning_ignore("integer_division")
	var ans = randi_range(a-a/2-1,a+a/2)
	print(ans)
	return ans

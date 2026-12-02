extends Parallax2D

var bpm = 75.0
var time = 60.0/bpm
var timer = 0
var mod
var bounce
var dist
var bouncen


func _process(delta: float) -> void:
	timer = timer + delta
	mod=fmod(timer,time)
	bounce = 2
	for child in get_children():
		dist = sqrt(pow(child.position.y-get_global_mouse_position().y, 2)+pow(child.position.x-get_global_mouse_position().x, 2))
		bouncen = bounce + 3*dist_calc(dist)
		child.scale.y=1+mod/bouncen
		child.scale.x=1+mod/-bouncen	
	
	
func dist_calc(num: float):
	return 2/(1+exp(-abs(0.01*num)))-1	

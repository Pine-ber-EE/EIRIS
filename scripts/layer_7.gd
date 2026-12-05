extends Parallax2D

var bpm = 75.0
var time = 60.0/bpm
var timer = 0
var mod


func _ready() -> void:
	#scroll_offset.x=-70
	#scroll_offset.y=-30
	pass


func _process(delta: float) -> void:
	timer = timer + delta*0.25
	mod = fmod(timer, time)
	var rot = 0.25
	for child in get_children():
		if mod > (time/4)*3:
			child.rotate(rot*delta)
		elif mod > (time/4)*1:
			child.rotate(-rot*delta)
		else:
			child.rotate(rot*delta)

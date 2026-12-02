extends CPUParticles2D

var start

func _process(delta: float) -> void:
	position=get_global_mouse_position()
	if start:
		show()
	else:
		hide()
	pass

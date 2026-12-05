extends Node2D
var room = 0
var lastpx = 0
var lastpy = 0
var enemy = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_tree().change_scene_to_file("res://scenes/start.tscn")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var px = $base/player.position.x
	var py
	if $base/player/AnimatedSprite2D.animation =="jump"&&$base/player/AnimatedSprite2D.frame==0:
		py = $base/player.position.y+10
	elif ($base/player/AnimatedSprite2D.animation =="left"||$base/player/AnimatedSprite2D.animation =="right")&&($base/player/AnimatedSprite2D.frame==1||$base/player/AnimatedSprite2D.frame==3):
		py = $base/player.position.y+3
	else:
		py = $base/player.position.y
	var a = 0.1
	px = lastpx*(a)+px*(1-(a))
	py = lastpy*(a)+py*(1-(a))
	$base/eiris.position.x=px
	$base/eiris.position.y=py
	if enemy == 1:
		$base/birbEnemy.playerx = px
		$base/birbEnemy.playery=py
	lastpx = px
	lastpy = py
	pass

extends Node2D

var bmp = 75
var start = false
var timer = 0
var whoosh = 0
var scroll = false
var lastpy = 0
var lastpx = 0


func _ready() -> void:
	pass

func _process(delta: float) -> void:
	
	eiris_follow()
	
	timer = timer + delta
	if Input.is_action_just_pressed("ui_accept"):
		scroll = true
		$base/player/Camera2D.scroll = true
		timer = 0
	
	if scroll&& timer>0.8 && $audio/whoo.playing == false && whoosh == 0:
		$audio/whoo.play()
		whoosh = 1
	$base/player/Camera2D.start = start
	$base/player.start = start
#	$CPUParticles2D.start = start
	if scroll && timer > 1 && abs($base/player/Camera2D.position.y) < 500:
		start = true
	if start && $audio/cipher.playing == false:
		$audio/cipher.play()
		$layer3.timer = 0

func dist_calc(num: float):
	return 7/(1+exp(-0.01*num))-7
	
func eiris_follow():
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
	lastpx = px
	lastpy = py

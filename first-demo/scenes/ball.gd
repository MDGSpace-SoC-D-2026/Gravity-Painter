extends Node2D

var velocity: Vector2=Vector2(200,0)

func _draw():
	draw_circle(Vector2(0,0),10.0,Color.WHITE)

func _physics_process(delta):
	position+=(velocity*delta)

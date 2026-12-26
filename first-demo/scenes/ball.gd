extends Node2D

@onready var planet: Node2D = $"../Planet"

var velocity: Vector2=Vector2(200,0)
var gravity_strength: float = 50000000.0
 
func _draw():
	draw_circle(Vector2(0,0),10.0,Color.WHITE)

func _physics_process(delta):
	var displacement=planet.global_position - global_position
	var distance= displacement.length()
	var direction= displacement.normalized()
	var acceleration:Vector2=direction*gravity_strength/(distance*distance)
	if distance<=250:
		velocity+=acceleration*delta
	position+=(velocity*delta)

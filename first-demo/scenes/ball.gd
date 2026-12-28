extends Node2D

@onready var planet: Node2D = $"../Planet"

var velocity: Vector2=Vector2(0,0)
var gravity_strength: float = 30000000.0
var is_dragging: bool=false
var is_launched: bool=false
var launch_strength: float = 3.0
var adjustment_speed: float= 240.0

func _draw():
	if is_dragging:
		draw_line(to_local(global_position),-get_local_mouse_position(),Color.SKY_BLUE,2.0,true)
	draw_circle(to_local(global_position),10.0,Color.WHITE)

func _physics_process(delta):
	if not is_dragging and not is_launched:
		if Input.is_action_pressed("up"):
			position.y -= adjustment_speed * delta
		if Input.is_action_pressed("down"):
			position.y += adjustment_speed * delta
	if is_dragging:
		queue_redraw()
	if is_launched==false:
		return
	var displacement=planet.global_position - global_position
	var distance= displacement.length()
	var direction= displacement.normalized()
	var acceleration:Vector2=direction*gravity_strength/(distance*distance)
	if distance<=250:
		velocity+=acceleration*delta
	position+=(velocity*delta)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Drag_ball"):
		var mouse_position: Vector2 = get_global_mouse_position()
		var dist_of_mouse_ball: float = global_position.distance_to(mouse_position)
		if dist_of_mouse_ball<=10 and not is_launched:
			is_dragging=true
			print("dragging started")
	if event.is_action_released("Drag_ball") and is_dragging:
		var mouse_position: Vector2 = get_global_mouse_position()
		is_dragging=false
		is_launched=true
		queue_redraw()
		print("launched")
		velocity= (global_position-mouse_position)*launch_strength
		print("launch Velocity:",velocity)

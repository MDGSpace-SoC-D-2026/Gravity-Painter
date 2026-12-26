extends Node2D

func _draw():
	draw_rect(Rect2(-1000.0,-1000.0,2000.0,2000.0),Color("#101629"))
	draw_circle(Vector2(0,0),250.0,Color(0.0,1.0,0.0,0.09))
	draw_circle(Vector2(0,0),40.0,Color.GREEN)
	draw_circle(Vector2(0,0),250.0,Color.GREEN,false,1.0,true)

extends Camera2D

var movement = Vector2.ZERO
onready var ui_motion = $ui_motion
var zoom_x = 1
var zoom_y = 1
var zoom_x_spr = 0
var zoom_y_spr = 0

var move_osc = 1

func _ready():
	zoom = Vector2(1, 1)
	pass
#	zoom_x_spr = -0.2
#	zoom_y_spr = -0.2
	
func _physics_process(delta: float) -> void:
	
	zoom_x_spr = lerp(zoom_x_spr, (zoom_x - zoom.x) * 0.5, 0.2)
	zoom.x += zoom_x_spr
	
	zoom_y_spr = lerp(zoom_y_spr, (zoom_y - zoom.y) * 0.5, 0.2)
	zoom.y += zoom_y_spr
	
	
#	position.y = abs(move_osc)
#	move_osc -= 1
#
#	if move_osc <= -10:
#		move_osc = 10
	
	position += movement * delta
	
	
#	if Input.is_action_just_pressed("esc"):
#		zoom_x_spr = -0.3
#		zoom_y_spr = -0.3
	position = position.linear_interpolate(get_global_mouse_position() / 15, delta * 5)

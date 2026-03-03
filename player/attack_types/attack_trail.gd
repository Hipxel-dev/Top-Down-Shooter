extends Line2D

var point_pos = Vector2.ZERO


func _physics_process(delta: float) -> void:
	point_pos = get_local_mouse_position()
	if get_point_count() < 5:
		for i in range(1):
			add_point(point_pos, get_point_count())
	else:
		remove_point(0)

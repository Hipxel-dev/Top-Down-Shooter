extends Camera2D


func _physics_process(delta: float) -> void:
	
	
	global.shake = global.shake / 1.1
	position = Vector2(rand_range(-global.shake, global.shake), rand_range(-global.shake, global.shake)).normalized() * global.shake * 1.1

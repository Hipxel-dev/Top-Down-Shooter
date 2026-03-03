extends CPUParticles2D


var timer = 6

func _ready() -> void:
	global.shake = 3000
	emitting = true
	$Level_up_circles.emitting = true
	
func _physics_process(delta: float) -> void:
	timer -= delta
	
	$Node2D.modulate -= Color8(0, 0, 0, 5)
	position = global.player_pos
	if emitting == false and $Level_up_circles.emitting == false and timer < 0:
		queue_free()

extends CPUParticles2D

func _ready() -> void:
	emitting = true
	
func _physics_process(delta: float) -> void:
	$light.modulate = $light.modulate / 1.3
	
	if emitting == false:
#		yield(get_tree(). create_timer(0.3), "timeout")
		queue_free()

extends CPUParticles2D

var decay = 0.1
	
func _physics_process(delta: float) -> void:
	decay -= delta
	if decay < 0:
		queue_free()

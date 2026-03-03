extends Sprite

func _ready() -> void:
	$CPUParticles2D.emitting = true

func _physics_process(delta: float) -> void:
	modulate = Color8(255, 0, 0, sin(OS.get_ticks_msec() * delta * 5) * 255)
	scale = scale / 1.3
	
	
	if $CPUParticles2D.emitting == false:
		queue_free()

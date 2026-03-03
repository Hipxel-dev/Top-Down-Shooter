extends Sprite

func _ready() -> void:
	$particles.emitting = true
	
func _physics_process(delta: float) -> void:
	self_modulate = self_modulate / 1.1
	if $particles.emitting == false:
		queue_free()

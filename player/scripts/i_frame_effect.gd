extends Sprite

func _ready() -> void:
	$CPUParticles2D.emitting = true
	
func _physics_process(delta: float) -> void:
	rotation_degrees += delta
	position = global.player_pos
	
	
	if global.player_i_frame <= -1:
		queue_free()

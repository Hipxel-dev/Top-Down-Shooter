extends AudioStreamPlayer2D

func _ready() -> void:
	if global.ammo < 50:
		pitch_scale = 3
	else:
		pitch_scale = rand_range(0.8, 1.2)
	
func _on_shoot_sound_finished() -> void:
	queue_free()

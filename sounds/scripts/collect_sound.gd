extends AudioStreamPlayer2D



func _on_collect_sound_finished() -> void:
	queue_free()

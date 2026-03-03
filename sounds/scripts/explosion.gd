extends AudioStreamPlayer2D




func _on_explosion_finished() -> void:
	queue_free()

extends AudioStreamPlayer2D



func _on_enemy_hurt_finished() -> void:
	queue_free()

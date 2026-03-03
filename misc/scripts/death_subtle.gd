extends Sprite

# SIZE CHANGED FROM VECTOR (2,3) TO VECTOR (1.5, 2)
# SIZE CHANGED FROM VECTOR (1.5, 2) TO VECTOR (1, 1)

func _ready() -> void:
	look_at(global.player_pos)
	yield(get_tree(). create_timer(0.001), "timeout")
	queue_free()
	

extends TileMap

var decay = 3
var loading = rand_range(3, 5)

func _physics_process(delta: float) -> void:
	if decay > 2.5:
		position = position.linear_interpolate(Vector2.ZERO, delta * 5)
	elif loading <= 0:
		position = position.linear_interpolate(Vector2(0, -500), delta * 5)
	position.y += -900 * delta
	
	loading -= delta
	decay -= delta
	if decay <= 0:
		queue_free()

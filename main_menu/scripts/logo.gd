extends Sprite

var decay = 1

func _ready() -> void:
	show()
	position.y = 0

func _physics_process(delta: float) -> void:
	
	decay -= delta
	
	position = position.linear_interpolate(Vector2.ZERO, delta * 5)
	if decay < 0:
		position.y += -60
		
	if Input.is_action_pressed("ui_accept"):
		queue_free()
	if decay < -1:
		queue_free()

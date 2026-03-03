extends Button

func _ready() -> void:
	$gradient.position = Vector2(1000, -1000)

func _physics_process(delta: float) -> void:
	$gradient.position = $gradient.position.linear_interpolate(Vector2(127, 20), delta * 10)
	
	if Input.is_action_just_pressed("shoot"):
		$gradient.position = Vector2(400, -400)

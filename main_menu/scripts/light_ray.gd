extends Sprite

var rand_motion_x = rand_range(-30, 30)
var falloff = rand_range(0, 20)
var decay = 5


func _ready() -> void:
	modulate = Color8(255, 255, 255, 0)
	scale.y = rand_range(30, 50)
	
func _physics_process(delta: float) -> void:
	position.x += rand_motion_x * delta
	position.y += falloff * delta
	
	scale.y = scale.y / 1.007
	
	decay -= delta
	if decay < 3:
		modulate = modulate / 1.01
	else:
		modulate += (Color8(255, 255, 255, 50) - modulate) * 0.01
		
	if decay <= 0:
		queue_free()

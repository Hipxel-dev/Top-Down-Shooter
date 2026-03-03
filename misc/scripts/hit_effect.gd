extends CPUParticles2D


func _ready() -> void:
	emitting = true
	look_at(global.player_pos)
	
func _physics_process(delta: float) -> void:
	$Sprite.scale = $Sprite.scale / 2
	if emitting != true:
		queue_free()

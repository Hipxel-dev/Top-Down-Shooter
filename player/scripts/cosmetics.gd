extends Node2D

func _ready() -> void:
	$ammo_circ_bar.value = global.ammo
	$ammo_circ_bar.max_value = global.max_ammo
	
func _physics_process(delta: float) -> void:
	if global.ammo > global.max_ammo:
		$ammo_circ_bar.modulate = Color8(sin(OS.get_ticks_msec() * delta * 5) * 255, 255, 255, 255)
	$ammo_circ_bar.value = global.ammo
	

	$aim.look_at(get_global_mouse_position())

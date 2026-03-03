extends Area2D

var ammo_increase = rand_range(30, 150)
var ammo_is_get = false
var magnetiize = false
var movement = Vector2.ZERO
var decay = 32

func _ready() -> void:
	round(ammo_increase)
	round(ammo_increase)
	round(ammo_increase)
	
func _physics_process(delta: float) -> void:
	decay -= 1 * delta
	movement = movement.linear_interpolate(Vector2.ZERO, delta * 3)
	position += movement * delta
	
	if magnetiize:
		movement += (global.player_pos - position) * 0.5
	
	if position.distance_squared_to(global.player_pos) < 15500:
		magnetiize = true
		
		if position.distance_squared_to(global.player_pos) < 1000:
			
			$ammo_text.bbcode_text = str(ammo_increase)
			$ammo_text.show()
			$ammo_text.rect_position.y += -1
			$sprite.hide()
			$particles.emitting = false
			
			if ammo_is_get != true:
				global.ammo_is_get = true
				global.ammo += round(ammo_increase)
				decay = 3
				ammo_is_get = true
				
	if decay < 0:
		queue_free()
				
				
			 

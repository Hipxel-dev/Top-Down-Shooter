extends KinematicBody2D

var trail_movement = Vector2.ZERO
var damage_effect = preload("res://player/player_damaged_effect_XL.tscn")


func _physics_process(delta: float) -> void:
	$Sprite.scale = $Sprite.scale.linear_interpolate(Vector2(0.2, 0.2), delta * 10)
	trail_movement += (get_global_mouse_position() - position) * 0.5
	trail_movement = trail_movement.linear_interpolate(Vector2.ZERO, delta * 5)
	
	if global.player_just_took_damage:
		trail_movement -= (get_global_mouse_position() - position).normalized() * 5000
		var player_damaged_effect_isnt = damage_effect.instance()
		add_child(player_damaged_effect_isnt)
	
	if Input.is_action_just_pressed("shoot_alt"):
		trail_movement += (get_global_mouse_position() - position) * 5
		
	
	move_and_slide(trail_movement)

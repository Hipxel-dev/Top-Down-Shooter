extends Sprite

var decay = 8
var movement = Vector2.ZERO
var starting_size = rand_range(0.25, 0.35)
var time_to_go_2_player = false
var magnetize_speed = rand_range(-0.1, -2)
var collect_sound = preload("res://sounds/collect_sound.tscn")

func _ready() -> void:
	movement += Vector2(rand_range(-500, 500), rand_range(-500, 500))
	scale = Vector2(starting_size, starting_size)
	
func _physics_process(delta: float) -> void:
	
	
#	modulate = Color8(sin(OS.get_ticks_usec() * delta * 2) * 255, sin(OS.get_ticks_usec() * delta * 2) * 255, 255, 255) # THIS PIECE OF SHIT CODE LAGS A LOT WTFFFFFFFF
#	movement.y += sin(OS.get_ticks_msec() * delta * 0.20) * 5 + starting_size
	position += movement * delta
	movement = movement.linear_interpolate(Vector2.ZERO, delta * 3.5)
	decay -= delta
	
	
	if decay < 0:
		queue_free()
#	yield(get_tree(). create_timer(0.3), "timeout")
	
	if position.distance_squared_to(global.player_pos) < 17999:
#		yield(get_tree(). create_timer(0.4), "timeout")
		time_to_go_2_player = true
	

	if time_to_go_2_player:
		movement += (global.player_pos - position) * (starting_size + magnetize_speed)
		if magnetize_speed < 1:
			magnetize_speed += 0.1
		
		
		if position.distance_squared_to(global.player_pos) < 500:
			global.xp += 1
			global.level_xp += 1
			var collect_sound_inst = collect_sound.instance()
			get_parent().add_child(collect_sound_inst)
			
			queue_free()
			

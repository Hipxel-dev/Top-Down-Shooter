extends Area2D

var hurt_sfx := preload("res://sounds/enemy_hurt.tscn")
var hit_effect = preload("res://enemy_res's/hit_effect.tscn")
var death_effect = preload("res://enemy_res's/death_effect.tscn")
var xp = preload("res://player/xp.tscn")


var health = 9999
var charge_time = 3
var movement = Vector2.ZERO
var rand_dir_interval = 0.5
var shake = 1

func _physics_process(delta: float) -> void:
	shake = shake / 2
#	$sprite.position.x = sin(OS.get_ticks_msec() * delta * 5) * shake
	$sprite.position = Vector2(rand_range(-shake, shake), rand_range(-shake, shake))
#	$sprite.scale = Vector2(rand_range(3, shake + 3), rand_range(3, shake + 3)) / 5
	
	position += movement * delta
	movement = movement / 1.1
	movement += (global.player_pos - position) * 0.1
	$Bullet_points.rotation_degrees = sin(OS.get_ticks_msec() * delta * 0.01) * 360
	$sprite.modulate = Color8(255, sin(OS.get_ticks_msec() * delta * 1) * 255, sin(OS.get_ticks_msec() * delta * 1) * 255, 255)
	
	rand_dir_interval -= delta
	
	if rand_dir_interval < 0:
		movement.x += rand_range(-3, 3)
		movement.y += rand_range(-3, 3)
		rand_dir_interval = 0.5
	
	
	if $Bullet_points.fire_rate >= -0.02 and $Bullet_points.fire_rate <= 0.02:
		$bullet_spawn_effect/Sprite.scale.y = 35
		$bullet_spawn_effect/Sprite2.scale.y = 35
		movement -= (global.player_pos - position).normalized() * 50
		movement += movement * 10
		$bullet_spawn_effect.look_at(global.player_pos)
	else:
		$bullet_spawn_effect/Sprite.scale.y = $bullet_spawn_effect/Sprite.scale.y / 1.1
		$bullet_spawn_effect/Sprite2.scale.y = $bullet_spawn_effect/Sprite2.scale.y / 1.1
func _on_enemy_bullet_hell_area_entered(area: Area2D) -> void:
	
	if not area.is_in_group("enemy"):
		shake = 50
#		$sprite.position = (global.player_pos - $sprite.position).normalized() * -500
#		shake += 50
		health -= global.bullet_damage
		var hit_effect_inst = hit_effect.instance()
		add_child(hit_effect_inst)
		
		var hit_sfx_inst = hurt_sfx.instance()
		hit_sfx_inst.position = position
		get_parent().add_child(hit_sfx_inst)
		
		$hit_sfx.pitch_scale = rand_range(1.9, 3.5)
		$hit_sfx.play()
		
		movement -= (global.player_pos - position).normalized() * 10
		if health < 0:
			
			for i in range(552):
				var xp_inst = xp.instance()
				xp_inst.position = position
				xp_inst.movement = Vector2(rand_range(-320, 320), rand_range(-320, 320))
				get_parent().add_child(xp_inst)
			
			var death_effect_inst = death_effect.instance()
			death_effect_inst.amount = 320
			death_effect_inst.position = position
			get_parent().add_child(death_effect_inst)
			queue_free()
	
	

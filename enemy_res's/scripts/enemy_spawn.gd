extends Area2D

var shake = 5
var health = 3000
var movement = Vector2.ZERO
var hit_effect = preload("res://enemy_res's/hit_effect.tscn")
var death_effect = preload("res://enemy_res's/death_effect.tscn")
var death_subtle = preload("res://enemy_res's/death_subtle.tscn")

var enemy = preload("res://enemy_res's/enemy.tscn")
var spawn_effect = preload("res://enemy_res's/enemy_spawn_effect.tscn")

var enemy_spawn_interval = 2

var xp = preload("res://player/xp.tscn")
var xp_amount : int = 200
var death_delay : float = 0.08
var effect 
var explosions_amount = 10
var die : bool = false



func _physics_process(delta: float) -> void:
	shake += enemy_spawn_interval
	enemy_spawn_interval -= delta
	if enemy_spawn_interval <= 0:
#		movement += Vector2(rand_range(-500, 500), rand_range(-500, 500))
		movement += movement * 1.5
		
		var enemy_inst_1 = enemy.instance()
		$bullet_point/point1.scale = Vector2(6, 6)
		enemy_inst_1.global_position = $bullet_point/point1.global_position
		enemy_inst_1.movement = Vector2(rand_range(-500, 500), rand_range(-500, 500)).normalized() * 500
		get_parent().add_child(enemy_inst_1)
		
		var spawn_effect_inst1 = spawn_effect.instance()
		spawn_effect_inst1.position = $bullet_point/point1.position
		add_child(spawn_effect_inst1)
		
		var enemy_inst_2 = enemy.instance()
		enemy_inst_2.global_position = $bullet_point/point2.global_position
		enemy_inst_2.movement = Vector2(rand_range(-500, 500), rand_range(-500, 500)).normalized() * 500
		get_parent().add_child(enemy_inst_2)
		
		var spawn_effect_inst2 = spawn_effect.instance()
		spawn_effect_inst1.position = $bullet_point/point1.position
		add_child(spawn_effect_inst2)
		
		$bullet_point/point2.scale = Vector2(6, 6)
		$bullet_point.modulate = Color8(32767, 32767, 32767, 255)
		
		enemy_spawn_interval = 3
	
	$bullet_point/point1.scale = $bullet_point/point1.scale.linear_interpolate(Vector2(0.8, 0.8), delta * 5)
	$bullet_point/point2.scale = $bullet_point/point2.scale.linear_interpolate(Vector2(0.8, 0.8), delta * 5)
	$bullet_point.modulate = $bullet_point.modulate.linear_interpolate(Color8(255, 255, 255, 255), delta * 5)
	
	
	position += movement * delta
	movement += (global.player_pos - position) * 0.1
	movement += (movement.normalized() * 350 - movement) * 0.1
	movement = movement.linear_interpolate(Vector2.ZERO, delta * 1)
	
	if health <= 0:
		self.modulate = Color8(0, 0, 0, 0)
		
		if explosions_amount >= 0:
			var death_effect_inst = death_effect.instance()
			death_effect_inst.lifetime = rand_range(5, 8)
			death_effect_inst.position = position + Vector2(rand_range(-360, 360), rand_range(-180, 180))
			death_effect_inst.scale_amount = 5
			get_parent().add_child(death_effect_inst)
			
			var death_subtle_inst = death_subtle.instance()
			death_subtle_inst.position = position + Vector2(rand_range(-320, 320), rand_range(-180, 180))
			get_parent().add_child(death_subtle_inst)
			
			var hit_effect_inst2 = hit_effect.instance()
			hit_effect_inst2.amount = 16
			hit_effect_inst2.scale_amount = 10
			add_child(hit_effect_inst2)
			
			explosions_amount -= 1
			global.shake += 5
			
		if die == false:
			var hit_effect_inst2 = hit_effect.instance()
			hit_effect_inst2.amount = 16
			hit_effect_inst2.scale_amount = 10
			add_child(hit_effect_inst2)
			
			
			var death_subtle_inst1 = death_subtle.instance()
			death_subtle_inst1.position = position
			get_parent().add_child(death_subtle_inst1)
		
			var death_effect_inst1 = death_effect.instance()
			death_effect_inst1.position = position
			get_parent().add_child(death_effect_inst1)
			
			global.combo += 1
			global.combo_decay += 0.5
			$Light.show()
			die = true
			
		global.shake = 50
		death_delay -= delta
		
#		for i in range(xp_amount):
#			var xp_inst = xp.instance()
#			xp_inst.position = position
#			get_parent().add_child(xp_inst)
#
#		if death_delay <= 0:
#			queue_free()
			
		if xp_amount >= 0:
			var xp_inst = xp.instance()
			xp_inst.position = position
			get_parent().add_child(xp_inst)
			xp_amount -= 1

		elif death_delay < 0:
			queue_free()
	
	
	shake = shake / 1.1
	$sprite.position = Vector2(rand_range(-shake, shake), rand_range(-shake, shake))
	
	if modulate != Color8(255, 0, 0, 255):
		yield(get_tree(). create_timer(0.1), "timeout")
		modulate = Color8(255, 0, 0, 255)
		
func _on_enemy_shoot_area_entered(_area: Area2D) -> void:
	global.shake += 0.1
	
	$hurt_sfx.play()
	$hurt_sfx.pitch_scale = rand_range(0.01, 2)
	movement = -movement / 5
	shake = 13
	modulate = Color8(99999, 99999, 99999, 255)
	health -= global.bullet_damage
	
	var hit_effect_inst = hit_effect.instance()
	hit_effect_inst.position = position
	get_parent().add_child(hit_effect_inst)
	
#	if health <= 0:
#		var hit_effect_inst2 = hit_effect.instance()
#		hit_effect_inst2.amount = 64
#		hit_effect_inst2.scale_amount = 10
#		add_child(hit_effect_inst2)
#
#		var death_subtle_inst = death_subtle.instance()
#		death_subtle_inst.position = position + Vector2(rand_range(-320, 320), rand_range(-180, 180))
#		get_parent().add_child(death_subtle_inst)
#
#		global.shake += 30
#		var death_effect_inst = death_effect.instance()
#		death_effect_inst.lifetime = rand_range(5, 15)
#		death_effect_inst.position = position + Vector2(rand_range(-360, 360), rand_range(-180, 180))
##		death_effect_inst.scale_amount = 5
#		get_parent().add_child(death_effect_inst)
#
#		var xp_inst_3 = xp.instance()
#		xp_inst_3.position = position
#		get_parent().add_child(xp_inst_3)
#
#		var xp_inst_2 = xp.instance()
#		xp_inst_2.position = position
#		get_parent().add_child(xp_inst_2)
#
#		var xp_inst_1 = xp.instance()
#		xp_inst_3.position = position
#		get_parent().add_child(xp_inst_1)
#
#		var xp_inst = xp.instance()
#		xp_inst.position = position
#		get_parent().add_child(xp_inst)
#
#		var xp_inst1 = xp.instance()
#		xp_inst1.position = position
#		get_parent().add_child(xp_inst1)
#		var xp_inst2 = xp.instance()
#		xp_inst2.position = position
#		get_parent().add_child(xp_inst2)
#		var xp_inst3 = xp.instance()
#		xp_inst3.position = position
#		get_parent().add_child(xp_inst3)
#		var xp_inst4 = xp.instance()
#		xp_inst4.position = position
#		get_parent().add_child(xp_inst4)
#		var xp_inst5 = xp.instance()
#		xp_inst5.position = position
#		get_parent().add_child(xp_inst5)
#		var xp_inst6 = xp.instance()
#		xp_inst6.position = position
#		get_parent().add_child(xp_inst6)
#		var xp_inst7 = xp.instance()
#		xp_inst7.position = position
#		get_parent().add_child(xp_inst7)
#
#		yield(get_tree(). create_timer(3.5), "timeout") 
#
#		global.shake += 320
#		queue_free()

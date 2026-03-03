extends KinematicBody2D

var spd : int = 200 
var movement := Vector2.ZERO
var bullet = preload("res://player/bullet.tscn")
var damaged_effect = preload("res://player/player_damaged_effect_XL.tscn")
var i_frame_effect = preload("res://player/i_frame_effect.tscn")

var level_up_effect = preload("res://player/effects/Level_up_effect.tscn")
var bullet_sfx = preload("res://sounds/shoot_sound.tscn")
var paused = false
var pause_menu = load("res://system/Pause_Menu.tscn")
var melee_attack = preload("res://player/attack_types/melee_attack.tscn")

var lunge_ability_avalaibility = 0.3 # second
var ammo_regen_rate : float = -0.01
var fire_rate : float = 0.1

func health_regen(delta):
	if global.health < global.max_health:
		global.health += delta
func knockback():
	global.player_add_velocity = global.player_add_velocity / 2
	position += global.player_add_velocity
func pause_system():
	if Input.is_action_just_pressed("esc") and not paused:
		paused = true
		var pause_menu_inst = pause_menu.instance()
		add_child(pause_menu_inst)
	else:
		paused = false
func dust_particle_emit_when_moving():
	if movement.distance_squared_to(Vector2.ZERO) < 300:
		$cosmetics/dust_trail.emitting = false
	else:
		$cosmetics/dust_trail.emitting = true

func _physics_process(delta: float) -> void:
	knockback()
	pause_system()
	health_regen(delta)
	dust_particle_emit_when_moving()
	position += movement * delta
	global.player_pos = position
	
	
	movement.x += (Input.get_action_strength("RIGHT") * spd - Input.get_action_strength("LEFT") * spd - movement.x) * 0.16
	movement.y += (Input.get_action_strength("DOWN") * spd - Input.get_action_strength("UP") * spd - movement.y) * 0.16
	movement = movement.linear_interpolate(Vector2.ZERO, delta * 5.6) # deceleration
	
	if Input.is_action_just_pressed("dash"):
		movement += movement.normalized() * 500
		

	fire_rate += 1 * delta
	
	if Input.is_action_just_pressed("shoot_alt"):
		lunge_ability_avalaibility = 0
	if Input.is_action_pressed("shoot_alt"):
		lunge_ability_avalaibility += delta
		
#	if Input.is_action_just_released("shoot_alt"): # heavy_sword_attack
#		position = (get_global_mouse_position() - position).normalized() * 500
#		yield(get_tree().create_timer(0.15), "timeout")
#		position = (get_global_mouse_position() - position).normalized() * 2500
#		lunge_ability_avalaibility = 0
#		if Input.is_action_pressed("shoot_alt"):
#			lunge_ability_avalaibility = -1
	
	if Input.is_action_pressed("shoot") and fire_rate >= 0.00 and global.ammo >= 0:
#		fire_rate = -0.003
		for i in range(2):
			global.ammo -= 1
			var bullet_inst = bullet.instance()
			bullet_inst.position = position + get_local_mouse_position().normalized() * 25
			get_parent().add_child(bullet_inst)
			$cosmetics/aim/shoot_point.modulate = Color8(99999, 99999, 99999, 255)
			$cosmetics/aim/shoot_point/gradient.scale.x = 2.2
			$sounds/shoot_sound.play()
			
#		var shoot_sound_inst = bullet_sfx.instance()
#		add_child(shoot_sound_inst)
#		movement += (get_global_mouse_position() - position).normalized() * -15
	if Input.is_action_just_pressed("shoot_alt"):
		global.ammo -= 100
		
		for i in range(44):
			var bullet_inst = bullet.instance()
			bullet_inst.position = position + get_local_mouse_position().normalized() * 25
			get_parent().add_child(bullet_inst)
			bullet_inst.velocity += Vector2(rand_range(-1.0,1.0),rand_range(-1.0,1.0)) * 1500
			
			$cosmetics/aim/shoot_point.modulate = Color8(99999, 99999, 99999, 255)
			$cosmetics/aim/shoot_point/gradient.scale.x = 12.2
		
		
#	elif Input.is_action_just_released("shoot_alt") and global.ammo >= 0 and fire_rate >= 0.00:
#		fire_rate = -0.5
#		global.shake = 16
#		for i in range(global.ammo / 4):
#			var bullet_inst = bullet.instance()
#			bullet_inst.position = position + get_local_mouse_position().normalized() * 25
#			get_parent().add_child(bullet_inst)
#			bullet_inst.velocity += Vector2(rand_range(-1000, 1000), rand_range(-1000, 1000))
#			$cosmetics/aim/shoot_point.modulate = Color8(99999, 99999, 99999, 255)
#			$cosmetics/aim/shoot_point/gradient.scale.x = 5.2
#			$sounds/shoot_sound.play()
#			$sounds/shotgun_sound.play()
#		global.ammo = 0
	else:
		$cosmetics/aim/shoot_point.modulate = Color8(0, 255, 255, 255)
		$cosmetics/aim/shoot_point/gradient.scale.x = 1
	if Input.is_action_pressed("shoot_alt"):
		global.shake += 1 * delta
		
	if global.ammo < global.max_ammo and not Input.is_action_pressed("shoot"):
		ammo_regen_rate -= 1 * delta
		if ammo_regen_rate <= 0:
			global.ammo += 5
			ammo_regen_rate = 0.0001 # def = 0.0001
			
	if global.ammo < global.max_ammo:
		global.ammo += global.combo / 2 * delta
	
	move_and_slide(movement)
	if global.player_just_took_damage:
		yield(get_tree(). create_timer(0.01), "timeout")
		global.combo = round(global.combo / 2)
		global.player_just_took_damage = false
		
		var i_frame_effect_inst = i_frame_effect.instance()
		get_parent().add_child(i_frame_effect_inst)
		
		var damage_effect_xl = damaged_effect.instance()
		add_child(damage_effect_xl)
		
	if global.player_i_frame >= 0:
		modulate = Color8(255, 255, 255, sin(OS.get_ticks_msec() * delta * 5) * 255)
	else:
		modulate = Color8(255, 255, 255, 255)
		
	if global.combo >= 0:
		global.combo_decay -= delta
	if global.combo_decay <= 0:
		global.combo -= 1
		global.combo_decay = 2
		
	# level and xp system
	if global.level_xp > global.level_up_treshold:
		global.level_up_treshold += 20
		global.level_xp = 0
		
		var level_up_inst = level_up_effect.instance()
		level_up_inst.position = position
		get_parent().add_child(level_up_inst)
		global.leveled_up = true
	
#	bullet_inst.target_location = (get_global_mouse_position() - global_position.normalized())


func _on_collision_chk_body_entered(body: Node) -> void:
	if movement.distance_squared_to(Vector2.ZERO) > 200:
#		queue_free()
#		movement = -movement * 1.3
		movement -= (get_global_mouse_position() - position).normalized() * 5000

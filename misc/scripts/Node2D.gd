extends Node2D

#var bullet = preload("res://bullet.tscn")
#var lifetime = 5
#var shake = 5

var enemy_bullet_hell_boss = preload("res://enemy_res's/bosses/enemy_bullet_hell.tscn")
var enemy_bullet_hell_boss_interval = 120

var enemy_shoot = preload("res://enemy_res's/enemy_spawn.tscn")
var enemy_shoot_spawn_interval = 30

var enemy = preload("res://enemy_res's/enemy.tscn")
var enemy_spawn_interval = 1

var ammo = preload("res://misc/ammo.tscn")
var ammo_spwn_interval = 3

var light_ray = preload("res://main_menu/light_ray.tscn")
var light_ray_add_interval = 1

func _ready() -> void:
	get_tree().get_root().CLEAR_MODE_ALWAYS 
	get_tree().get_root().debug_draw = Viewport.DEBUG_DRAW_DISABLED
	get_tree().get_root().size_override_stretch = true
#	get_tree().get_root().own_world = true
	get_tree().get_root().handle_input_locally = true
	get_tree().get_root().disable_3d = true
	
#	get_tree().get_root().render_direct_to_screen = true


func _physics_process(delta):
#	if Input.is_action_just_pressed("esc"):
#		global.player_pos = Vector2.ZERO
#		get_tree().change_scene("res://main_menu/main_menu.tscn")
	
	if global.player_i_frame >= 0.5:
		Engine.time_scale = 0.6
	else:
		Engine.time_scale = 1
	
	
	$camera_holder.position = $camera_holder.position.linear_interpolate(global.player_pos, delta * 5)
	$camera_holder.position = $camera_holder.position.linear_interpolate(get_global_mouse_position(), delta * 1)
	
	enemy_bullet_hell_boss_interval -= delta
	if enemy_bullet_hell_boss_interval <= 0:
		var enemy_bullet_hell_boss_inst = enemy_bullet_hell_boss.instance()
		enemy_bullet_hell_boss_inst.position = global.player_pos + Vector2(rand_range(-320, 320), rand_range(-180, 180))
		get_parent().add_child(enemy_bullet_hell_boss_inst)
		enemy_bullet_hell_boss_interval = 155
		
	enemy_shoot_spawn_interval -= delta
	if enemy_shoot_spawn_interval <= 0:
		var enemy_spawn_inst = enemy_shoot.instance()
		enemy_spawn_inst.position = global.player_pos + Vector2(rand_range(-320, 320), rand_range(-180, 180))
		get_parent().add_child(enemy_spawn_inst)
		enemy_shoot_spawn_interval = 115
	
	if global.health <= 0:
		$player.position = Vector2.ZERO
		global.health = global.max_health
		
	enemy_spawn_interval -= delta
	if enemy_spawn_interval <= 0:
		var enemy_inst = enemy.instance()
		enemy_inst.position = global.player_pos + Vector2(rand_range(-320, 320), rand_range(-180, 180))
		get_parent().add_child(enemy_inst)
		enemy_spawn_interval = rand_range(0, 0.5)
		
	ammo_spwn_interval -= delta
	if ammo_spwn_interval <= 0:
		var ammo_inst = ammo.instance()
		ammo_inst.position = global.player_pos + Vector2(rand_range(-320, 320), rand_range(-180, 180))
		get_parent().add_child(ammo_inst)
		ammo_spwn_interval = rand_range(1, 2)
		
#	if Input.is_action_pressed("shoot"):
#		var bullet_inst = bullet.instance()
#		get_parent().add_child(bullet_inst)
#		shake = 5
		
#	shake = shake / 1.06
#	$Camera2D.position = Vector2(rand_range(-shake, shake), rand_range(-shake, shake))

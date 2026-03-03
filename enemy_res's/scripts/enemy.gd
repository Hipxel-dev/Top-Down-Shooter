extends Area2D

var shake = 5
var health : int = 100

var movement := Vector2.ZERO
var hit_effect := preload("res://enemy_res's/hit_effect.tscn")
var death_effect := preload("res://enemy_res's/death_effect.tscn")
var death_subtle := preload("res://enemy_res's/death_subtle.tscn")
var xp = preload("res://player/xp.tscn")
var hurt_sfx := preload("res://sounds/enemy_hurt.tscn")
var explosion_sfx := preload("res://sounds/explosion.tscn")
var not_in_main_menu = true
var decay = 3

var xp_amount : int = round(rand_range(6, 9))
var death_delay : float = 0.08
var effect 
var die : bool = false

func _ready() -> void:
	movement += (global.player_pos - position).normalized() * -800

func _physics_process(delta):
	position += movement * delta
	movement += (movement.normalized() * 200 - movement) * 0.1
	movement += (global.player_pos - position) * 0.1
	movement = movement.linear_interpolate(Vector2.ZERO, delta * 1)
	
	shake = shake / 1.05
	$cross.position = Vector2(rand_range(-shake, shake), rand_range(-shake, shake))
	
	if modulate != Color8(255, 0, 0, 255):
		yield(get_tree(). create_timer(0.1), "timeout")
		modulate = Color8(255, 0, 0, 255)
		
#	$cross.modulate = $cross.modulate.linear_interpolate(Color.red, delta * 20)
	
	if global.player_i_frame >= 0:
		movement += (global.player_pos - position) * -10
		
	if health <= 0:
		var hit_effect_inst = hit_effect.instance() # one more hit_effect to sell the impact...
		hit_effect_inst.scale_amount = 5
		hit_effect_inst.emission_sphere_radius = 120
		add_child(hit_effect_inst)
		
		if die != true:
			global.just_killed_an_enemy = true
			var death_subtle_inst = death_subtle.instance()
			death_subtle_inst.position = position
			get_parent().add_child(death_subtle_inst)
		
			var death_effect_inst = death_effect.instance()
			death_effect_inst.position = position
			get_parent().add_child(death_effect_inst)
			
			var explosion_sfx_inst = explosion_sfx.instance()
			explosion_sfx_inst.position = position
			get_parent().add_child(explosion_sfx_inst)
			
			global.combo += 1
			global.combo_decay += 0.5
			$Light.show()
			die = true
			
		global.shake = 5
		death_delay -= delta
		
		if xp_amount >= 0:
			var xp_inst = xp.instance()
			xp_inst.position = position
			get_parent().add_child(xp_inst)
			xp_amount -= 1
		elif death_delay < 0:
			queue_free()
		
	if position.distance_squared_to(global.player_pos) < 100:
		if global.player_i_frame <= 0:
			global.player_i_frame = 1.5
			global.player_just_took_damage = true
			movement = (global.player_pos - position).normalized() * -1000
			global.health -= 15
			
			effect = preload("res://player/player_damaged_effect.tscn")
			var player_damaged_effect_inst = effect.instance()
			player_damaged_effect_inst.position = position
			get_parent().add_child(player_damaged_effect_inst)
			queue_free()
		
	if global.player_just_took_damage:
		shake = 13
		if position.distance_squared_to(global.player_pos) < 55000:
			var death_effect_inst = death_effect.instance()
			death_effect_inst.position = position
			get_parent().add_child(death_effect_inst)
			
#			effect = preload("res://player/player_damaged_effect.tscn")
#			var player_damaged_effect_inst = effect.instance()
#			player_damaged_effect_inst.position = position
#			get_parent().add_child(player_damaged_effect_inst)
			queue_free()
			
#		movement = Vector2.ZERO
#		movement = (global.player_pos - position).normalized() * -500
#		yield(get_tree(). create_timer(0.05), "timeout")


func _on_enemy_area_entered(area: Area2D) -> void:
	if area.is_in_group("enemy") == false:
		$bullet_impact.pitch_scale = rand_range(1.9, 3.5)
		$bullet_impact.play()
		
		var hit_effect_inst = hit_effect.instance()
		hit_effect_inst.position = position
		get_parent().add_child(hit_effect_inst)
		
		var hurt_sfx_inst = hurt_sfx.instance()
		hurt_sfx_inst.position = position
		hurt_sfx_inst.pitch_scale = rand_range(0.8, 1.2)
		get_parent().add_child(hurt_sfx_inst)
			
		movement = -movement
		shake = 15
		modulate = Color8(99999, 99999, 99999, 255)
		health -= global.bullet_damage


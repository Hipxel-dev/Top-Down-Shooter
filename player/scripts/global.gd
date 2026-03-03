extends Node

var shake = 3

var player_pos = Vector2.ZERO
var player_add_velocity = Vector2.ZERO

var health = 100
var max_health = 100

var combo = 0
var combo_decay = 2.5
var xp = 0
var level_xp = 0
var level_up_treshold = 100
var coins = 0
var ammo = 250
var max_ammo = 250

var bullet_damage = 15

var player_just_took_damage = false
var ammo_is_get = false
var leveled_up = false
var player_i_frame = 0

var just_killed_an_enemy = false

var game_tick_rate 

func _physics_process(delta: float) -> void:
#	game_tick_rate = Engine.iterations_per_second * delta
	global.player_i_frame -= delta
	
	if player_just_took_damage:
		yield(get_tree(). create_timer(0.001), "timeout")
		player_just_took_damage = false
		
	if just_killed_an_enemy:
		yield(get_tree(). create_timer(0.001), "timeout")
		just_killed_an_enemy = false
		

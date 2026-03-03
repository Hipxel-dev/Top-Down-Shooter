extends Node2D

var bullet = preload("res://enemy_res's/enemy_bullet.tscn")
var laser = preload("res://enemy_res's/bosses/boss_res/laser_bullet_hell.tscn")
var fire_rate = 1
var laser_fire_rate = 0.1


func _physics_process(delta: float) -> void:
	fire_rate -= delta
	if fire_rate <= 0:
		for i in range(6):
			var bullet_inst = bullet.instance()
			bullet_inst.global_position = global_position
			bullet_inst.velocity = Vector2(rand_range(-220, 220), rand_range(-220, 220))
#			bullet_inst.velocity -= (global.player_pos - bullet_inst.position).normalized() * 400
			add_child(bullet_inst)
			
		fire_rate = 3
	laser_fire_rate -= delta
	if laser_fire_rate < 0:
		var laser_inst = laser.instance()
		laser_inst.position = Vector2(2, 10)
		add_child(laser_inst)
		
		laser_fire_rate = 15

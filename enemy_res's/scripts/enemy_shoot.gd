extends Area2D

var bullet =preload("res://enemy_res's/enemy_bullet.tscn")
var hit_effect = preload("res://enemy_res's/hit_effect.tscn")
var death_effect = preload("res://enemy_res's/death_effect.tscn")
var death_effect_subtle = preload("res://enemy_res's/death_subtle.tscn")

var health = 2000

var fire_rate = 0.1


func _physics_process(delta: float) -> void:
	fire_rate -= delta
	$arc.look_at(global.player_pos)
	
	if fire_rate <= 0:
		var bullet_inst = bullet.instance()
		bullet_inst.position = $arc/arc_point.global_position
		bullet_inst.charge_time = 0
		bullet_inst.look_at(global.player_pos)
		bullet_inst.get_node("light").scale = Vector2(0.4, 0.4)
		bullet_inst.velocity = (get_local_mouse_position() - bullet_inst.position).normalized() * 25
		
		get_parent().add_child(bullet_inst)
		fire_rate = 1
	
func _on_enemy_bullet_area_entered(area: Area2D) -> void:
	health -= global.bullet_damage
	
	var hit_effect_inst = hit_effect.instance()
	add_child(hit_effect_inst)
	
	if health <= 0:
		queue_free()

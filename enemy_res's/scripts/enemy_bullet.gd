extends Area2D

var decay = 3
var charge_time = rand_range(1, 1.2)
var velocity := Vector2.ZERO
var target_velocity := Vector2.ZERO

func _ready() -> void:
	velocity += (global.player_pos - position) * rand_range(2, 3)

func _physics_process(delta: float) -> void:
	position += velocity * delta
	min(velocity.x, 5)
	min(velocity.y, 5)
	
	$light.scale = $light.scale / 1.1
	velocity = velocity.linear_interpolate(Vector2.ZERO, delta * 2)
	
	$bullet.modulate = Color8(255, sin(OS.get_ticks_msec() * delta * 5) * 100, sin(OS.get_ticks_msec() * delta * 5) * 100, 255)
	
	charge_time -= delta
	
	if charge_time > -0.1 and charge_time < 0.1:
		target_velocity = global.player_pos
		velocity += (target_velocity - position).normalized() * 300
		
		
	if charge_time > 0:
		look_at(global.player_pos)
		set_as_toplevel(true)
	
		
	decay -= delta
	
	if decay <= 0:
		queue_free()
		
	if decay < 1:
		scale = scale / 1.1
		

#	$Line2D.add_point(global.player_pos, $Line2D.get_point_count())

func _on_enemy_bullet_body_entered(body: Node) -> void:
	if body.name == "player":
		global.health -= 5
		global.player_just_took_damage = true
		global.player_i_frame = 3

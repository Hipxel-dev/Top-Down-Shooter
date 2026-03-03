extends Area2D

var target_location := Vector2.ZERO
var velocity := Vector2.ZERO

var decay = 3 
#const spread := 200
var scale_scale := rand_range(0.8, 1.2)
var cloud 
var hit_effect 

func _ready() -> void:
	$Sprite.modulate = Color8(rand_range(0, 250), 255, 255, 255)
	scale = Vector2(scale_scale, scale_scale)
#	$smokes.scale_amount = scale_scale
	velocity = (get_global_mouse_position() - position).normalized() * 1000
	velocity += Vector2(rand_range(-200, 200), rand_range(-200, 200))
	
func _physics_process(delta: float) -> void:
	decay -= delta
	if decay < 0:
		queue_free()
		
#	target_location = get_global_mouse_position()
	position += velocity * delta
	
#	target_location += target_location
#	velocity += (target_location - position) * 0.16
#	velocity = velocity.linear_interpolate(Vector2.ZERO, delta * 3)
#	velocity = velocity / 1.05
	
	if velocity.distance_squared_to(Vector2.ZERO) < 1000:
		scale -= Vector2(5, 5) * delta
		$smokes.scale_amount -= 5 * delta
		
#		scale = scale / 1.1
#		$smokes.scale_amount = $smokes.scale_amount / 1.1
		if scale < Vector2(0.1, 0.1):
			queue_free()


func _on_bullet_body_entered(body: Node) -> void:
	cloud = preload("res://misc/cloud_particle.tscn")
	var cloud_particle_inst = cloud.instance(PackedScene.GEN_EDIT_STATE_DISABLED)
	cloud_particle_inst.position = position
	get_parent().add_child(cloud_particle_inst)
	$cloud_hit.pitch_scale = rand_range(0.05, 2)
	$cloud_hit.play()
	velocity = -velocity
	global.shake += 0.1
	decay = 0.05
func _on_bullet_area_entered(area: Area2D) -> void:
	if not area.is_in_group("bullet"):
		cloud = preload("res://misc/cloud_particle.tscn")
		hit_effect = preload("res://misc/white_circle.tscn")
		var hit_effect_inst = hit_effect.instance()
		add_child(hit_effect_inst)
		
		var cloud_particle_inst = cloud.instance()
		cloud_particle_inst.position = position
		cloud_particle_inst.color = Color8(255, 0, 0, 255)
		cloud_particle_inst.amount = 1
		get_parent().add_child(cloud_particle_inst)
		
		velocity = -velocity
		velocity += Vector2(rand_range(-500, 500), rand_range(-500, 500))
		decay = 0.05 # makes it die
		






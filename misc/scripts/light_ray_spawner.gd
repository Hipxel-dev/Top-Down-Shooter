extends Node2D

var light_ray_add_interval = 2
var light_ray = preload("res://main_menu/light_ray.tscn")

func _physics_process(delta: float) -> void:
	light_ray_add_interval -= delta
	if light_ray_add_interval <= 0:
		var light_ray_isnt = light_ray.instance()
		light_ray_isnt.position = position + Vector2(rand_range(-10, 10), position.y)
#		light_ray_isnt.position = position + Vector2(rand_range(-100, 100), rand_range(-150, -50))
		get_parent().add_child(light_ray_isnt)
		light_ray_add_interval = rand_range(0.1, 2)

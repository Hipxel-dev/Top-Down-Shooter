extends Node2D

var last_point = 0
var shake = 1

var click_effect = preload("res://main_menu/click_effect.tscn")
var light_ray = preload("res://main_menu/light_ray.tscn")
var light_ray_add_interval = 2
var fire_rate = 0.1

var bullet = preload("res://player/bullet.tscn")
var enemy = preload("res://enemy_res's/enemy.tscn")
var spawn_rate = 3
var player_wants_to_fight_for = 5 # seconds

var trail_movement = Vector2.ZERO
var shoot_charge = 1

func update_settings():
	OS.window_fullscreen = optionscomfig.fullscreen
	OS.vsync_enabled = optionscomfig.vsync
	

func _ready() -> void:
	player_wants_to_fight_for = -1
#	pass
#	OS.window_fullscreen = true


func _physics_process(delta: float) -> void:
#	$particles.modulate = Color8(sin(OS.get_ticks_msec() * delta * 5) * 255, 255, 255, 255)
	global.player_pos = $trails.position # i find it hard to elimilate instances from level to level.

	
	if $Camera2D/Ui.menu_state == 1:
		$Tilemap.modulate += (Color8(100, 100, 100, 255) - $Tilemap.modulate) * 0.1
	else:
		$Tilemap.modulate += (Color8(200, 200, 255, 255) - $Tilemap.modulate) * 0.1
	
	spawn_rate -= delta
	if spawn_rate <= 0 and player_wants_to_fight_for >= 0:
		var enemy_inst = enemy.instance()
		enemy_inst.position = Vector2(rand_range(-200, 200), rand_range(-200, 200))
		enemy_inst.not_in_main_menu = false
		add_child(enemy_inst)
		enemy_inst.xp_amount = -1
		spawn_rate = rand_range(0.5, 3)
	
	$particles.position = get_local_mouse_position()
	$Tilemap.position.y = sin(OS.get_ticks_msec() * delta * 0.1) * 5
#	$Tilemap.position.x = sin(OS.get_ticks_msec() * delta * 0.1) * 5
	
	light_ray_add_interval -= delta
	if light_ray_add_interval <= 0:
		var light_ray_isnt = light_ray.instance()
		light_ray_isnt.position = Vector2(rand_range(-10, 10), rand_range(-100, -90))
		get_parent().add_child(light_ray_isnt)
		light_ray_add_interval = rand_range(0, 1)
	
#	if Input.is_action_pressed("shoot"):
#		var click_effect_inst = click_effect.instance()
#		click_effect_inst.position = get_local_mouse_position() 
#		get_parent().add_child(click_effect_inst)
#		shake = 5
	
	fire_rate += delta
	
	if Input.is_action_pressed("shoot"):
		if shoot_charge <= 0.3:
			shoot_charge += delta
		if Input.is_action_pressed("shoot") and shoot_charge >= 0.3 and fire_rate >= 0:
			fire_rate = -0.1
			$trails/Sprite.scale = Vector2(0.4, 0.4)
			for i in range(5):
				var bullet_inst = bullet.instance()
				bullet_inst.get_node("smokes").emitting = false
				bullet_inst.position = $trails.position
				bullet_inst.scale_scale = 1.4
				bullet_inst.z_index = -1
				get_parent().add_child(bullet_inst)
			player_wants_to_fight_for += delta
	else:
		if shoot_charge >= 0:
			shoot_charge -= delta
		if player_wants_to_fight_for >= -3:
			player_wants_to_fight_for -= delta
		shake = shake / 1.1
#		bullet_inst.velocity = (get_local_mouse_position() - bullet_inst.position).normalized() * 1000
	
	$Camera2D.position = Vector2(rand_range(-shake, shake), rand_range(-shake, shake)).normalized() * shake

func _on_mouse_scan_play_area_entered(area: Area2D) -> void:
	$Camera2D/Ui/buttons/play.rect_position.x += 4
	
func _on_mouse_scan_play_area_exited(area: Area2D) -> void:
	$Camera2D/Ui/buttons/play.rect_position.x -= 4
	
func _on_mouse_scan_options_area_entered(area: Area2D) -> void:
	$Camera2D/Ui/buttons/options.rect_position.x += 4
	
func _on_mouse_scan_options_area_exited(area: Area2D) -> void:
	$Camera2D/Ui/buttons/options.rect_position.x -= 4

func _on_mouse_scan_quit_area_entered(area: Area2D) -> void:
	$Camera2D/Ui/buttons/quit.rect_position.x += 4
	
func _on_mouse_scan_quit_area_exited(area: Area2D) -> void:
	$Camera2D/Ui/buttons/quit.rect_position.x -= 4

#func _on_mouse_scanner_retuen_area_entered(area: Area2D) -> void:
#	$Camera2D/Ui/buttons/return.rect_position.x += 4
#
#func _on_mouse_scanner_retuen_area_exited(area: Area2D) -> void:
#	$Camera2D/Ui/buttons/return.rect_position.x -= 4

func _on_vsync_scan_area_entered(area: Area2D) -> void:
	$Camera2D/Ui/options_buttons/Vsync.rect_position.x += 4

func _on_vsync_scan_area_exited(area: Area2D) -> void:
	$Camera2D/Ui/options_buttons/Vsync.rect_position.x -= 4

func _on_scan_fullscreen_area_entered(area: Area2D) -> void:
	$Camera2D/Ui/options_buttons/Fullscreen.rect_position.x += 4
	
func _on_scan_fullscreen_area_exited(area: Area2D) -> void:
	$Camera2D/Ui/options_buttons/Fullscreen.rect_position.x -= 4

func _on_scan_multi_area_entered(area: Area2D) -> void:
	$Camera2D/Ui/options_buttons/Multithreading.rect_position.x += 4

func _on_scan_multi_area_exited(area: Area2D) -> void:
	$Camera2D/Ui/options_buttons/Multithreading.rect_position.x -= 4

func _on_scan_quit_area_entered(area: Area2D) -> void:
	$Camera2D/Ui/quit_confirmation/quit_now.rect_position.x += 4

func _on_scan_quit_area_exited(area: Area2D) -> void:
	$Camera2D/Ui/quit_confirmation/quit_now.rect_position.x -= 4

func _on_scan_back_area_entered(area: Area2D) -> void:
	$Camera2D/Ui/quit_confirmation/nope_go_back.rect_position.x += 4

func _on_scan_back_area_exited(area: Area2D) -> void:
	$Camera2D/Ui/quit_confirmation/nope_go_back.rect_position.x -= 4

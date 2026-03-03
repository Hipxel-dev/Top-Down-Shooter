extends Node2D

var options_state = false
var quit_state = false
var play_state = false

var play_pos = Vector2(64, 79)
var options_pos = Vector2(64, 105)
var quit_pos = Vector2(64, 131)
var return_pos = Vector2(16, 46)
var title_pos = Vector2(-162, -90)
var box_pos = Vector2(-98.5, -16.5)

var scale_osc = 0.01

var max_index = 3
var min_index = 1
var select_index = 1

var play_hovered = false
var options_hovered = false
var quit_hovered = false
var return_hovered = false

var vsync_hovered = false
var fullscreen_hovered = false
var multithreading_hovered = false

var quit_now_hovered = false
var nope_hovered = false

var game_scene = load("res://arena.tscn")
var cloud_transition = preload("res://main_menu/cloud_transition.tscn")

func _ready() -> void:
	var cloud_transition_inst = cloud_transition.instance()
	cloud_transition_inst.position.y = 100
	get_parent().add_child(cloud_transition_inst)
	# gotta scramble those buttons heheh
	$buttons/play.rect_position.x = 50000
	$buttons/options.rect_position.x = 50000
	$buttons/quit.rect_position.x = 50000
	$buttons/return.rect_position.x = 50000

func _unhandled_input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("UP") or Input.is_action_just_pressed("ui_up"):
		if select_index > min_index:
			select_index -= 1
			get_tree().get_root().warp_mouse(Vector2(get_tree().get_root().size.x / 2, get_tree().get_root().size.x / 2))
		
	if Input.is_action_just_pressed("DOWN") or Input.is_action_just_pressed("ui_down"):
		if select_index < max_index:
			select_index += 1
			get_tree().get_root().warp_mouse(Vector2(get_tree().get_root().size.x / 2, get_tree().get_root().size.x / 2))
	
func button_positioning(delta):
	if play_hovered or select_index == 1 and not options_state and not quit_state:
		$buttons/play/text.rect_position.x += 1
		$buttons/play.rect_position.x += 1
	$buttons/play/text.rect_position = $buttons/play/text.rect_position.linear_interpolate(Vector2(4, 1), delta * 5)
	
	if options_hovered or select_index == 2:
		$buttons/options/text.rect_position.x += 1
		$buttons/options.rect_position.x += 1
	$buttons/options/text.rect_position = $buttons/options/text.rect_position.linear_interpolate(Vector2(4, 1), delta * 5)
		
	if quit_hovered or select_index == 3:
		$buttons/quit/text.rect_position.x += 1
		$buttons/quit.rect_position.x += 1
		
	$buttons/quit/text.rect_position = $buttons/quit/text.rect_position.linear_interpolate(Vector2(4, 1), delta * 5)
	if vsync_hovered or select_index == 1 and options_state:
		$options_buttons/Vsync/text.rect_position.x += 1
		$options_buttons/Vsync.rect_position.x += 1
	$options_buttons/Vsync/text.rect_position = $options_buttons/Vsync/text.rect_position.linear_interpolate(Vector2(4, 1), delta * 5)
	
	if fullscreen_hovered or select_index == 2 and options_state:
		$options_buttons/Fullscreen.rect_position.x += 1
		$options_buttons/Fullscreen/text.rect_position.x += 1
	$options_buttons/Fullscreen/text.rect_position = $options_buttons/Fullscreen/text.rect_position.linear_interpolate(Vector2(4, 1), delta * 5)
	
	if multithreading_hovered or select_index == 3 and options_state:
		$options_buttons/Multithreading.rect_position.x += 1
		$options_buttons/Multithreading/text.rect_position.x += 1
	$options_buttons/Multithreading/text.rect_position = $options_buttons/Multithreading/text.rect_position.linear_interpolate(Vector2(4, 1), delta * 5)
	
	if quit_now_hovered or select_index == 2:
		$quit_confirmation/quit_now.rect_position.x += 1
		$quit_confirmation/quit_now/text.rect_position.x += 1
	$quit_confirmation/quit_now/text.rect_position = $quit_confirmation/quit_now/text.rect_position.linear_interpolate(Vector2(4, 1), delta * 5)
	
	if nope_hovered or select_index == 1:
		$quit_confirmation/nope_go_back.rect_position.x += 1
		$quit_confirmation/nope_go_back/text.rect_position.x += 1
	$quit_confirmation/nope_go_back/text.rect_position = $quit_confirmation/nope_go_back/text.rect_position.linear_interpolate(Vector2(4, 1), delta * 5)
	
	$buttons/play.rect_position = $buttons/play.rect_position.linear_interpolate(play_pos, delta * 10)
	$buttons/options.rect_position = $buttons/options.rect_position.linear_interpolate(options_pos, delta * 10)
	$buttons/quit.rect_position = $buttons/quit.rect_position.linear_interpolate(quit_pos, delta * 10)
	$buttons/return.rect_position = $buttons/return.rect_position.linear_interpolate(return_pos, delta * 10)
	$title_text.rect_position = $title_text.rect_position.linear_interpolate(title_pos, delta * 10)
	$box.position = $box.position.linear_interpolate(box_pos, delta * 10)
	
func _physics_process(delta: float) -> void:
#	$title_text/gradient.position.y += sin(OS.get_ticks_msec() * delta * 0.20) * 0.2
#	$title_text.rect_position.y -= sin(OS.get_ticks_msec() * delta * 0.20) * 0.2
	
	button_positioning(delta)
	if play_state or options_state or quit_state:
		$buttons/play.rect_position += Vector2(50, 50)
		$buttons/options.rect_position += Vector2(100, 100)
		$buttons/quit.rect_position += Vector2(150, 150)
#		$buttons/return.rect_position = $buttons/return.rect_position.linear_interpolate(return_pos, delta * 5)
	else:
		$buttons/return.rect_position.x += -20
	
	$Mouse_hover_point.position = get_local_mouse_position()
	
	if options_state:
		$title_text.text = str("Options")
		$options_buttons/Vsync.rect_position = $options_buttons/Vsync.rect_position.linear_interpolate(play_pos, delta * 10)
		$options_buttons/Fullscreen.rect_position = $options_buttons/Fullscreen.rect_position.linear_interpolate(options_pos + Vector2(0, -6), delta * 10)
		$options_buttons/Multithreading.rect_position = $options_buttons/Multithreading.rect_position.linear_interpolate(quit_pos + Vector2(0, -12), delta * 10)
	else:
		$options_buttons/Vsync.rect_position -= Vector2(15, 15)
		$options_buttons/Fullscreen.rect_position -= Vector2(25, 25)
		$options_buttons/Multithreading.rect_position -= Vector2(50, 50)
		
	if quit_state:
		max_index = 2
		$buttons/return.rect_position.x += -50
		$title_text.text = str("Really quit?")
		$quit_confirmation/nope_go_back.rect_position = $quit_confirmation/nope_go_back.rect_position.linear_interpolate(play_pos, delta * 10)
		$quit_confirmation/quit_now.rect_position = $quit_confirmation/quit_now.rect_position.linear_interpolate(options_pos, delta * 10)
	else:
		max_index = 3
		$quit_confirmation/nope_go_back.rect_position += Vector2(20, 20)
		$quit_confirmation/quit_now.rect_position += Vector2(40, 40)
		
	if Input.is_action_just_pressed("shoot") and play_hovered and play_state != true or Input.is_action_just_pressed("ui_accept") and select_index == 1 and not options_state and not quit_state:
		$box.position.x += -150
		$title_text.text = str("Now loading.")
		var cloud_transition_inst = cloud_transition.instance()
		cloud_transition_inst.position.y = 100
		get_parent().add_child(cloud_transition_inst)
		
		yield(get_tree(). create_timer(0.5), "timeout")
		get_tree().change_scene_to(game_scene)
		get_tree().queue_delete(self)
	
	if Input.is_action_just_pressed("shoot") and options_hovered and options_state != true or Input.is_action_just_pressed("ui_accept") and select_index == 2 and not options_state and not quit_state:
		$box.position.x += -150
		$title_text.rect_position.y += -200
		options_state = true
		select_index = 1
		
	if Input.is_action_just_pressed("shoot") and quit_hovered and quit_state != true or Input.is_action_just_pressed("esc") and quit_state != true or Input.is_action_just_pressed("ui_accept") and select_index == 3 and not options_state and not play_state:
		$box.position.x += -150
		options_state = false
		play_state = false
		quit_state = true
#		get_tree().quit()
		$title_text.rect_position.y += -150
		select_index = 1
		
	if Input.is_action_just_pressed("shoot") and quit_now_hovered or Input.is_action_just_pressed("ui_accept") and quit_state and select_index == 2:
		get_tree().quit()
		
	if Input.is_action_just_pressed("shoot") and nope_hovered or Input.is_action_just_pressed("ui_accept") and select_index == 1 and quit_state:
		$box.position.x += -1000
		$title_text.text = str("Cloud Combat")
		$title_text.rect_position.y += 250
		quit_state = false
		select_index = 1
		
	if Input.is_action_just_pressed("shoot") and return_hovered or Input.is_action_just_pressed("esc") and not play_state and not options_state:
		$box.position.x += -1000
		$title_text.rect_position.y += 150
		options_state = false
		play_state = false
		quit_state = false
		$title_text.text = str("Cloud Combat")
		select_index = 1
		

		
#	scale_osc = sin(OS.get_ticks_msec() * delta * 0.20) * 0.01

#	$box.scale.x += scale_osc
#	$box.modulate += Color8(0, 0, 0, 10)
#	$box.modulate = Color8(0, 0, 0, sin(abs(OS.get_ticks_msec() * delta * 0.5)) * abs(60))
 
func _on_mouse_scan_play_area_entered(area: Area2D) -> void:
	play_hovered = true

func _on_mouse_scan_play_area_exited(area: Area2D) -> void:
	play_hovered = false
	
func _on_mouse_scan_options_area_entered(area: Area2D) -> void:
	options_hovered = true

func _on_mouse_scan_options_area_exited(area: Area2D) -> void:
	options_hovered = false
	
func _on_mouse_scan_quit_area_entered(area: Area2D) -> void:
	quit_hovered = true

func _on_mouse_scan_quit_area_exited(area: Area2D) -> void:
	quit_hovered = false
	
func _on_mouse_scanner_retuen_area_entered(area: Area2D) -> void:
	return_hovered = true

func _on_mouse_scanner_retuen_area_exited(area: Area2D) -> void:
	return_hovered = false

func _on_scan_quit_area_entered(area: Area2D) -> void:
	quit_now_hovered = true

func _on_scan_quit_area_exited(area: Area2D) -> void:
	quit_now_hovered = false

func _on_scan_back_area_entered(area: Area2D) -> void:
	nope_hovered = true

func _on_scan_back_area_exited(area: Area2D) -> void:
	nope_hovered = false

func _on_vsync_scan_area_entered(area: Area2D) -> void:
	vsync_hovered = true

func _on_vsync_scan_area_exited(area: Area2D) -> void:
	vsync_hovered = false

func _on_scan_fullscreen_area_entered(area: Area2D) -> void:
	fullscreen_hovered = true

func _on_scan_fullscreen_area_exited(area: Area2D) -> void:
	fullscreen_hovered = false

func _on_scan_multi_area_entered(area: Area2D) -> void:
	multithreading_hovered = true
	
func _on_scan_multi_area_exited(area: Area2D) -> void:
	multithreading_hovered = false

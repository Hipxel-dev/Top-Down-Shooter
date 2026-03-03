extends Node2D

var play_pos = Vector2(64, 79)
var options_pos = Vector2(64, 103)
var quit_pos = Vector2(64, 128)

var tutorial_pos = Vector2(64, 79)
var cloud_lvl_pos = Vector2(64, 165)

var vsync_pos = Vector2(64, 79)
var fullscreen_pos = Vector2(64, 100)
var particle_amount_pos = Vector2(64, 121)
var null = Vector2(64, 142)

var return_pos = Vector2(17, 46)
var title_pos = Vector2(-162, -90)
var box_pos = Vector2(-98.5, -16.5)
var text_pos = Vector2(4, 1)
var return_text_pos = Vector2(6, 2)

var nope_pos = Vector2(64, 79)
var quit_now_pos = Vector2(64, 105)

var selected_button_lerp = Vector2(0.5, -0.5)
var select_index = 1
var max_index = 3
var min_index = 1

var menu_state = 0 # 0 = MAIN MENU 1 = PLAY 2 = OPTIONS 3 = QUIT CONFIRMATION
var some_input_just_happened = false
var quit_pressed = false
var move_when_some_input_just_happened_y = 10

var osc = 0
var particles_amount = 100
var shadow_movement = Vector2.ZERO

func _input(event: InputEvent) -> void:

	if event.is_action_pressed("DOWN") or Input.is_action_pressed("ui_down"):
		some_input_just_happened = true
	if event.is_action_pressed("UP") or Input.is_action_pressed("ui_up"):
		some_input_just_happened = true

		
	if event.is_action_pressed("scroll_down"):
		some_input_just_happened = true
		if select_index < max_index:
			select_index += 1
			$cycle_sound.play()
			$cycle_sound.pitch_scale += select_index / 6
			
	if event.is_action_pressed("scroll_up"):
		some_input_just_happened = true
		if select_index > min_index:
			select_index -= 1
			$cycle_sound.play()
			$cycle_sound.pitch_scale -= select_index / 6
			
	if Input.is_action_pressed("scroll_down") or Input.is_action_pressed("scroll_up"):
		some_input_just_happened = true
		
func dim_background_when_selecting_level():
	pass
	
func some_input_just_happened():
	if Input.is_action_just_pressed("UP") or Input.is_action_just_pressed("ui_down"):
		some_input_just_happened = true
		move_when_some_input_just_happened_y = -5
	if Input.is_action_just_pressed("UP") or Input.is_action_just_pressed("ui_up"):
		some_input_just_happened = true
		move_when_some_input_just_happened_y = 5
		
	if Input.is_action_just_pressed("DOWN") or Input.is_action_just_pressed("UP") or Input.is_action_just_pressed("ui_down") or Input.is_action_just_pressed("scroll_up"):
		some_input_just_happened = true
	else:
#		yield(get_tree(). create_timer(0.01), "timeout")
		some_input_just_happened = false
func animate(boxpos, titlepos):
	$box.position = boxpos
	$title_text.rect_position = title_pos
func menu_return_anim():
	$box.position.x += -500
	$title_text.rect_position.y += 200
func menu_go_to_option_anim():
	$box.position.x += -500
	$title_text.rect_position.y += -200
func edit_index_clamp_based_on_menu_state():
	if menu_state == 0: # MAIN MENU
		min_index = 1
		max_index = 3
	elif menu_state == 1: # PLAY
		min_index = 0
		max_index = 2
	elif menu_state == 2:
		min_index = 0
		max_index = 3
	elif menu_state == 3:
		min_index = 1
		max_index = 2
func hotkeys():
	if Input.is_action_just_pressed("esc") and menu_state != 0:
		menu_state = 0
		select_index = 0
	else:
		if Input.is_action_just_pressed("esc"):
			get_tree().reload_current_scene()
			menu_state = 3
func interpolate_text(delta):
	if menu_state == 0:
		$title_text.text = str("Cloud Combat")
		$buttons/play/text.rect_position = $buttons/play/text.rect_position.linear_interpolate(text_pos, delta * 5)
		$buttons/options/text.rect_position = $buttons/options/text.rect_position.linear_interpolate(text_pos, delta * 5)
		$buttons/quit/text.rect_position = $buttons/quit/text.rect_position.linear_interpolate(text_pos, delta * 5)
	elif menu_state == 1:
		$title_text.text = str("Level select")
		$lvl_select/tutorial/text.rect_position = $lvl_select/tutorial/text.rect_position.linear_interpolate(text_pos, delta * 5)
		$lvl_select/cloud_fortress/text.rect_position = $lvl_select/cloud_fortress/text.rect_position.linear_interpolate(text_pos, delta * 5)
	elif menu_state == 2:
		$title_text.text = str("Options")
		$options_buttons/Fullscreen/text.rect_position = $options_buttons/Fullscreen/text.rect_position.linear_interpolate(text_pos, delta * 5)
		$options_buttons/Vsync/text.rect_position = $options_buttons/Vsync/text.rect_position.linear_interpolate(text_pos, delta * 5)
		$options_buttons/particle_amount/text.rect_position = $options_buttons/particle_amount/text.rect_position.linear_interpolate(text_pos, delta * 5)
	elif menu_state == 3:
		$title_text.text = str("Really quit?")
		$quit_confirmation/nope_go_back/text.rect_position = $quit_confirmation/nope_go_back/text.rect_position.linear_interpolate(text_pos, delta * 5)
		$quit_confirmation/quit_now/text.rect_position = $quit_confirmation/quit_now/text.rect_position.linear_interpolate(text_pos, delta * 5)
func interpolate_menus(delta):
	if menu_state == 0: # MAIN MENU
		$buttons/play.rect_position = $buttons/play.rect_position.linear_interpolate(play_pos, delta * 10)
		$buttons/options.rect_position = $buttons/options.rect_position.linear_interpolate(options_pos, delta * 10)
		$buttons/quit.rect_position = $buttons/quit.rect_position.linear_interpolate(quit_pos, delta * 10)
	
	elif menu_state == 1: # PLAY
		$lvl_select/tutorial.rect_position = $lvl_select/tutorial.rect_position.linear_interpolate(tutorial_pos, delta * 10)
		$lvl_select/cloud_fortress.rect_position = $lvl_select/cloud_fortress.rect_position.linear_interpolate(cloud_lvl_pos, delta * 10)
	elif menu_state == 2: # OPTIONS
		$options_buttons/Vsync.rect_position = $options_buttons/Vsync.rect_position.linear_interpolate(vsync_pos, delta * 10)
		$options_buttons/Fullscreen.rect_position = $options_buttons/Fullscreen.rect_position.linear_interpolate(fullscreen_pos, delta * 10)
		$options_buttons/particle_amount.rect_position = $options_buttons/particle_amount.rect_position.linear_interpolate(particle_amount_pos, delta * 10)
	elif menu_state == 3: # QUIT CONFIRMATION
		$quit_confirmation/nope_go_back.rect_position = $quit_confirmation/nope_go_back.rect_position.linear_interpolate(nope_pos, delta * 10)
		$quit_confirmation/quit_now.rect_position = $quit_confirmation/quit_now.rect_position.linear_interpolate(quit_now_pos, delta * 10)
		
	$buttons/return/text.rect_position = $buttons/return/text.rect_position.linear_interpolate(return_text_pos, delta * 5)
	if not menu_state == 0 and not menu_state == 3:
		$buttons/return.rect_position = $buttons/return.rect_position.linear_interpolate(return_pos, delta * 10)
	else:
		$buttons/return.rect_position = $buttons/return.rect_position.linear_interpolate(return_pos + Vector2(-50, 0), delta * 10)
	# General_stuff that shouldnt be modified its movement
	$title_text.rect_position = $title_text.rect_position.linear_interpolate(title_pos, delta * 10)
	$box.position = $box.position.linear_interpolate(box_pos, delta * 10)
func sort_menus_when_not_needed(delta):
	if not menu_state == 0:
		$buttons/play.rect_position = $buttons/play.rect_position.linear_interpolate(play_pos + Vector2(300, 200), delta * 10)
		$buttons/options.rect_position = $buttons/options.rect_position.linear_interpolate(options_pos + Vector2(600, 300), delta * 10)
		$buttons/quit.rect_position = $buttons/quit.rect_position.linear_interpolate(quit_pos + Vector2(900, 400), delta * 10)
	if not menu_state == 1: 
		$lvl_select/tutorial.rect_position = $lvl_select/tutorial.rect_position.linear_interpolate(tutorial_pos + Vector2(500, -250), delta * 10)
		$lvl_select/cloud_fortress.rect_position = $lvl_select/cloud_fortress.rect_position.linear_interpolate(cloud_lvl_pos + Vector2(1000, -300), delta * 10)
	if not menu_state == 2:
		$options_buttons/Vsync.rect_position = $options_buttons/Vsync.rect_position.linear_interpolate(vsync_pos + Vector2(-200, -200), delta * 10)
		$options_buttons/Fullscreen.rect_position = $options_buttons/Fullscreen.rect_position.linear_interpolate(fullscreen_pos + Vector2(-250, -250), delta * 10)
		$options_buttons/particle_amount.rect_position = $options_buttons/particle_amount.rect_position.linear_interpolate(particle_amount_pos + Vector2(-300, -300), delta * 10)
	if not menu_state == 3:
		$quit_confirmation/quit_now.rect_position = $quit_confirmation/quit_now.rect_position.linear_interpolate(quit_now_pos + Vector2(250, 250), delta * 10)
		$quit_confirmation/nope_go_back.rect_position = $quit_confirmation/nope_go_back.rect_position.linear_interpolate(nope_pos + Vector2(350, 350), delta * 10)
func control_select_index():
	if Input.is_action_just_pressed("DOWN") or Input.is_action_just_pressed("ui_down") or Input.is_action_pressed("scroll_down"):
		if select_index < max_index:
			select_index += 1
			$cycle_sound.play()
			$cycle_sound.pitch_scale += select_index / 6
	if Input.is_action_just_pressed("UP") or Input.is_action_just_pressed("ui_up") or Input.is_action_pressed("scroll_up"):
		if select_index > min_index:
			select_index -= 1
			$cycle_sound.play()
			$cycle_sound.pitch_scale -= select_index / 6
func move_buttons_when_selected(delta):
	if menu_state == 0: # MAIN MENU
		if select_index == 1:
			if some_input_just_happened:$buttons/play.rect_position.y += move_when_some_input_just_happened_y
				
			$buttons/play.rect_position += selected_button_lerp
			$buttons/play/text.rect_position.x += 1
		elif select_index == 2:
			if some_input_just_happened:$buttons/options.rect_position.y += move_when_some_input_just_happened_y
			
			$buttons/options.rect_position += selected_button_lerp
			$buttons/options/text.rect_position.x += 1
		elif select_index == 3:
			if some_input_just_happened:$buttons/quit.rect_position.y += move_when_some_input_just_happened_y
			
			$buttons/quit.rect_position += selected_button_lerp
			$buttons/quit/text.rect_position.x += 1
	if menu_state == 1: # PLAY
		if select_index == 1:
			if some_input_just_happened:$lvl_select/tutorial.rect_position.y += move_when_some_input_just_happened_y
			$lvl_select/tutorial.rect_position.x += 2
			$lvl_select/tutorial/text.rect_position.x += 1
		elif select_index == 2:
			if some_input_just_happened:$lvl_select/cloud_fortress.rect_position.y += move_when_some_input_just_happened_y
			$lvl_select/cloud_fortress.rect_position.x += 2
			$lvl_select/cloud_fortress/text.rect_position.x += 1
	if menu_state == 2: # OPTIONS
		if select_index == 1:
			if some_input_just_happened:$options_buttons/Vsync.rect_position.y += move_when_some_input_just_happened_y
			$options_buttons/Vsync.rect_position += selected_button_lerp
			$options_buttons/Vsync/text.rect_position.x += 1
		elif select_index == 2:
			if some_input_just_happened:$options_buttons/Fullscreen.rect_position.y += move_when_some_input_just_happened_y
			$options_buttons/Fullscreen.rect_position += selected_button_lerp
			$options_buttons/Fullscreen/text.rect_position.x += 1
		elif select_index == 3:
			if some_input_just_happened:$options_buttons/particle_amount.rect_position.y += move_when_some_input_just_happened_y
			$options_buttons/particle_amount.rect_position += selected_button_lerp
			$options_buttons/particle_amount/text.rect_position.x += 1
			
			$options_buttons/particle_amount/text/cycle_value_symbol.position.x = -4 + sin(OS.get_ticks_msec() * delta * 0.20) * 3
			$options_buttons/particle_amount/text/cycle_value_symbol2.position.x = 199 + sin(OS.get_ticks_msec() * delta * 0.20) * -3
			$options_buttons/particle_amount/text/cycle_value_symbol.show()
			$options_buttons/particle_amount/text/cycle_value_symbol2.show()
		if select_index != 3:
			$options_buttons/particle_amount/text/cycle_value_symbol.hide()
			$options_buttons/particle_amount/text/cycle_value_symbol2.hide()
	if menu_state == 3: #QUIT
		if select_index == 1:
			if some_input_just_happened:$quit_confirmation/nope_go_back.rect_position.y += move_when_some_input_just_happened_y
			$quit_confirmation/nope_go_back.rect_position += selected_button_lerp
			$quit_confirmation/nope_go_back/text.rect_position.x += 1
		if select_index == 2:
			if some_input_just_happened:$quit_confirmation/quit_now.rect_position.y += move_when_some_input_just_happened_y
			$quit_confirmation/quit_now.rect_position += selected_button_lerp
			$quit_confirmation/quit_now/text.rect_position.x += 1
func _ready() -> void:
	$options_buttons/Vsync/text.text = str("Vsync                     : Off")
	$options_buttons/Vsync/text.text = str("Vsync                     : On")
	$options_buttons/Fullscreen/text.text = str("Window Mode            : Fullscreen")
	$options_buttons/Fullscreen/text.text = str("Window Mode            : Windowed")
	$options_buttons/particle_amount/text.text = str("Particle amount        : ", particles_amount)
func quit_animation():
	if quit_pressed:
		position.x += 50
func cycle_shadows(delta):
	$Button_shadow.position = $Button_shadow.position.linear_interpolate(Vector2(-230,-133), delta * 10)
	if menu_state == 0:
		$Button_shadow/menu_shadow.show()
	else:
		$Button_shadow/menu_shadow.hide()
	if menu_state == 1:
		pass
	else:
		pass
	if menu_state == 2:
		$Button_shadow/option_shadow.show()
	else:
		$Button_shadow/option_shadow.hide()
	
func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		$menu_open.play()
	cycle_shadows(delta)
	dim_background_when_selecting_level()
	some_input_just_happened()
	edit_index_clamp_based_on_menu_state()
	hotkeys()
	interpolate_text(delta)
	interpolate_menus(delta)
	control_select_index()
	move_buttons_when_selected(delta)
	sort_menus_when_not_needed(delta)
	quit_animation()
	
	# Check user input
	if menu_state == 0:
		if Input.is_action_just_pressed("ui_accept") and select_index == 1:
			menu_state = 1 # PLAY
			$box.position.x = 800
			$title_text.rect_position.y = -200
			$buttons/play/text.rect_position.x = 5
			yield(get_tree(). create_timer(0.05), "timeout")
			select_index = 1
			$Button_shadow.position += Vector2(-200, 200)
		elif Input.is_action_just_pressed("ui_accept") and select_index == 2:
			menu_state = 2 # OPTIONS
			$buttons/options/text.rect_position.x = 5
			$box.position.x = -200
			$title_text.rect_position.y = -200
			yield(get_tree(). create_timer(0.05), "timeout")
			select_index = 1
			$Button_shadow.position += Vector2(-200, 200)
		elif Input.is_action_just_pressed("ui_accept") and select_index == 3:
			menu_state = 3 # QUIT
			$buttons/quit/text.rect_position.x = 5
			$title_text.rect_position.y = -200
			$box.position.x = -200
			yield(get_tree(). create_timer(0.05), "timeout")
			select_index = 1
			$Button_shadow.position += Vector2(-200, 200)
	if menu_state == 1:
		if Input.is_action_just_pressed("ui_accept") and select_index == 0:
			menu_state = 0
			$box.position.x = -200
			$title_text.rect_position.y = 200
			select_index = 1
			$Button_shadow.position += Vector2(-200, 200)
		elif Input.is_action_just_pressed("ui_accept") and select_index == 1:
			$lvl_select/tutorial.rect_position.x = 100
			yield(get_tree(). create_timer(0.2), "timeout")
			get_tree().change_scene("res://tutorial_arena.tscn")
		elif Input.is_action_just_pressed("ui_accept") and select_index == 2:
			$lvl_select/cloud_fortress.rect_position.x = 100
			yield(get_tree(). create_timer(0.2), "timeout")
			get_tree().change_scene("res://arena.tscn")
	if menu_state == 2:
		if Input.is_action_just_pressed("ui_accept") and select_index == 0:
			select_index = 2
			menu_state = 0 # MAIN MENU
			$box.position.x = -200
			$title_text.rect_position.y = 200
			$Button_shadow.position += Vector2(-200, 200)
		elif Input.is_action_just_pressed("ui_accept") and select_index == 1:
			$options_buttons/Vsync.rect_position.x = 100
			if OS.vsync_enabled == true:
				$options_buttons/Vsync/text.text = str("Vsync                     : Off")
				OS.vsync_enabled = false
			else:
				$options_buttons/Vsync/text.text = str("Vsync                     : On")
				OS.vsync_enabled = true
		elif Input.is_action_just_pressed("ui_accept") and select_index == 2:
			$options_buttons/Fullscreen.rect_position.x = 100
			if OS.window_fullscreen == false:
				OS.window_fullscreen = true
				$options_buttons/Fullscreen/text.text = str("Window Mode            : Fullscreen")
			else:
				$options_buttons/Fullscreen/text.text = str("Window Mode            : Windowed")
				OS.window_fullscreen = false
				
		elif Input.is_action_just_pressed("ui_accept") and select_index == 3:
			if particles_amount >= 100:
				particles_amount = 0
			else:
				particles_amount += 10
			$options_buttons/particle_amount.rect_position.x += 10
			$options_buttons/particle_amount/text.text = str("Particle amount        : ", particles_amount)
		elif Input.is_action_just_pressed("RIGHT") and select_index == 3:
			if particles_amount >= 100:
				particles_amount = 100
				$cycle_sound.play()
			else:
				$cycle_sound.play()
				particles_amount += 10
			$options_buttons/particle_amount.rect_position.x += 10
			$options_buttons/particle_amount/text.text = str("Particle amount        : ", particles_amount)
			
		elif Input.is_action_just_pressed("LEFT") and select_index == 3:
			if particles_amount <= 0:
				particles_amount = 0
				$cycle_sound.play()
			else:
				$cycle_sound.play()
				particles_amount += -10
			$options_buttons/particle_amount.rect_position.x += -10
			$options_buttons/particle_amount/text.text = str("Particle amount        : ", particles_amount)
	if menu_state == 3:
		if Input.is_action_just_pressed("ui_accept") and select_index == 1:
			menu_state = 0
#			$title_text.rect_position.y = -200
			$box.position.x = -200
			$title_text.rect_position.y = 200
			select_index = 3
			$Button_shadow.position += Vector2(-200, 200)
		elif Input.is_action_just_pressed("ui_accept") and select_index == 2:
			menu_state = -1
			quit_pressed = true
			$buttons/return.rect_position.x += INF
			yield(get_tree(). create_timer(1), "timeout")
			get_tree().quit()
	
	if select_index == 0:
		if some_input_just_happened:
			$buttons/return.rect_position.y += 5
		$buttons/return/selected_indication.scale.x += (1 - $buttons/return/selected_indication.scale.x) * 0.5
	else:
		$buttons/return/selected_indication.scale.x += (0 - $buttons/return/selected_indication.scale.x) * 0.5























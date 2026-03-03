extends Node2D

var current_camera_lock = Vector2.ZERO
var current_tutorial_rect_size = 0
var tutorial_rect_sizes = [
	Vector2(100, 10),
	Vector2(100, 100)
]

var spr_x = 0
var spr_y = 0

var camera_mode_room_based = true
var camera_spr = Vector2.ZERO

func _ready() -> void:
	$Tutorial_element/text_rect.margin_bottom = 0
	$Tutorial_element/text_rect.margin_left = 0
	$Tutorial_element/text_rect.margin_right = 0
	$Tutorial_element/text_rect.margin_top = 0
	
	$player/Ui.hide()

func _physics_process(delta: float) -> void:
	global.ammo = 500
	if Input.is_action_just_pressed("esc"):
		get_tree().reload_current_scene()
	
#	var spring_x = 0
#	var target_x = 50
#	var x = 0
#
#	spring_x = lerp(spring_x, (target_x - x) * 0.2, 0.5)
#	x += spring_x
	
	spr_x = lerp(spr_x, (tutorial_rect_sizes[current_tutorial_rect_size].x - $Tutorial_element/text_rect.margin_right) * 0.5, 0.2)
	$Tutorial_element/text_rect.margin_right += spr_x
	$Tutorial_element/text_rect.margin_left += -spr_x
	
	spr_y = lerp(spr_y, (tutorial_rect_sizes[current_tutorial_rect_size].y - $Tutorial_element/text_rect.margin_bottom) * 0.5, 0.2)
	$Tutorial_element/text_rect.margin_bottom += spr_y
	$Tutorial_element/text_rect.margin_top += -spr_y
	
#	$Tutorial_element/text_rect/rect_collision/CollisionShape2D.scale.x = $Tutorial_element/text_rect.margin_right / 50
#	$Tutorial_element/text_rect/rect_collision/CollisionShape2D.scale.x = -$Tutorial_element/text_rect.margin_right / 100
	
	if Input.is_action_just_pressed("shoot_alt") and camera_mode_room_based == false:
		camera_mode_room_based = true
	else:
		camera_mode_room_based = false
		
	if Input.is_action_just_pressed("dash"):
		$Tutorial_element/text_rect.margin_bottom = 0
		$Tutorial_element/text_rect.margin_left = 0
		$Tutorial_element/text_rect.margin_right = 0
		$Tutorial_element/text_rect.margin_top = 0
		
	
	spr_x = 1
	spr_y = 1
	
#	$Tilemap.position.y = sin(OS.get_ticks_msec() * delta * 2) * 2
#	$Tilemap.position = Vector2(rand_range(-10, 10), rand_range(-10, 10))
	
#	$Tutorial_element/text_rect.margin_right = tutorial_rect_sizes[current_tutorial_rect_size].x
#	$Tutorial_element/text_rect.margin_left = -tutorial_rect_sizes[current_tutorial_rect_size].x
#	$Tutorial_element/text_rect.margin_bottom = tutorial_rect_sizes[current_tutorial_rect_size].y
#	$Tutorial_element/text_rect.margin_top = -tutorial_rect_sizes[current_tutorial_rect_size].y
	
	$Sprite.rect_position = $Sprite.rect_position.linear_interpolate(current_camera_lock, delta * 10)
	$Sprite.hide()
	$Sprite.text = str(
						current_camera_lock
#						delta
#						sin(OS.get_ticks_msec() * delta * 2) * 2
					)
					
	if camera_mode_room_based:
		if global.player_pos.x >= current_camera_lock.x + 280:
			current_camera_lock.x += 480
			$whoosh_camera_sound.play()
		elif global.player_pos.x <= current_camera_lock.x - 280:
			$whoosh_camera_sound.play()
			current_camera_lock.x -= 480
			
		if global.player_pos.y >= current_camera_lock.y + 140:
			$whoosh_camera_sound.play()
			current_camera_lock.y += 270
		elif global.player_pos.y <= current_camera_lock.y - 140:
			$whoosh_camera_sound.play()
			current_camera_lock.y -= 270
		camera_spr = lerp(camera_spr, (current_camera_lock - $Camera2D.position) * 0.1, 0.3)
		$Camera2D.position += camera_spr
	elif camera_mode_room_based == false:
		$Camera2D.position = $Camera2D.position.linear_interpolate(global.player_pos, delta * 5)
		

	
#	$Camera2D.position = $Camera2D.position.linear_interpolate(current_camera_lock, delta * 5)

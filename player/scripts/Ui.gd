extends CanvasLayer

onready var health = $health
onready var health_under = $health_under
onready var ammo = $ammo
onready var tween = $Tween
onready var ammo_txt = $ammo_txt

# sin(OS.get_ticks_msec() * delta * 0.20) * 30

var combo_up_effect = preload("res://player/combo_up_effect.tscn")
var player_damaged_effect_healthbar = preload("res://player/damaged_effect_healthbar.tscn")

var combo_shake_effect = 0
var current_combo_rank = 0


var combo_rank = [
	"",
	"Okay!", # Anyone has some good combo rank names?
	"Nice",
	"Crazy!",
	"Awesome!",
	"Incredeble!",
	"ok holy shit"
]
var combo_display_color = [
	Color8(0, 0, 0, 255),
	Color8(0, 0, 255, 255),
	Color8(0 ,255 ,0, 255),
	Color8(255, 0, 0, 255),
	Color8(100, 100, 255, 255),
	Color8(255, 255, 0, 255),
	Color8(40, 40, 244, 255)
]

func calculate_how_cool_the_player_is():
	current_combo_rank = floor((global.combo / 10) + 1)
	if current_combo_rank > 6:
		current_combo_rank = 6
		
#	if global.combo < 10:
#		current_combo_rank = 1
#
#	elif global.combo < 20:
#		current_combo_rank = 2
#
#	elif global.combo < 30:
#		current_combo_rank = 3
#
#	elif global.combo < 40:
#		current_combo_rank = 4
#
#	elif global.combo < 50:
#		current_combo_rank = 5
#
#	elif global.combo < 60:
#		current_combo_rank = 6
	
	
func _physics_process(delta):
	calculate_how_cool_the_player_is()
#	health_under.modulate = Color8(sin(OS.get_ticks_msec() * delta * abs(10)) * abs(255), 0, 0, 255)
	tween.interpolate_property(health_under, "value", health_under.value, global.health, 20.0, Tween.TRANS_ELASTIC, Tween.EASE_OUT)
	
		
	if global.combo >= 5:
		$ComboUI.position = $ComboUI.position.linear_interpolate(Vector2.ZERO, delta * 5)
		$ComboUI/Combo_amount/gradient.modulate = combo_display_color[current_combo_rank]
		
		if combo_shake_effect > 0.1:
			$ComboUI.position = Vector2(rand_range(-combo_shake_effect * 6, combo_shake_effect * 2), rand_range(-combo_shake_effect, combo_shake_effect))
		
		combo_shake_effect = combo_shake_effect / 1.1
		
		if global.player_just_took_damage:
			
			var player_damaged_healthbar_inst = player_damaged_effect_healthbar.instance()
			player_damaged_healthbar_inst.position = global.player_pos
			get_parent().add_child(player_damaged_healthbar_inst)
			
			combo_shake_effect = 500
			
			
		if global.just_killed_an_enemy:
			combo_shake_effect = 2
			var combo_up_effect_inst = combo_up_effect.instance()
			combo_up_effect_inst.position = Vector2(480, 13)
			add_child(combo_up_effect_inst)
			$ComboUI.position.x = -10
		
	elif global.combo <= 1:
		$ComboUI.position = $ComboUI.position.linear_interpolate(Vector2(200, 0), delta * 5)
		
	$ComboUI/Combo_amount.bbcode_text = str(global.combo, " Combo  ", combo_rank[current_combo_rank])
	$ComboUI/combo_bar.max_value = 2.5
	$ComboUI/combo_bar.value = global.combo_decay
	
	
	if global.leveled_up:
		$levelbar.max_value = global.level_up_treshold
		
		
	tween.interpolate_property($levelbar, "value", $levelbar.value, global.level_xp, 1.5, Tween.TRANS_ELASTIC, Tween.EASE_OUT)
	tween.interpolate_property(ammo, "value", ammo.value, global.ammo, 1.0, Tween.TRANS_ELASTIC, Tween.EASE_OUT)
	tween.start()
	ammo.max_value = global.max_ammo
	ammo_txt.text = str(global.ammo)
#	ammo_txt.text = str((global.ammo / global.max_ammo) * 100)
	global.ammo = round(global.ammo)
	
	health.value = global.health
	
	if global.ammo > global.max_ammo:
		ammo.modulate = Color8(0, 9999,9999, 255)
	else:
		ammo.modulate = Color8(255, 255, 255, 255)
#	if global.ammo > 1 or global.ammo < 10:
#		$ammo_txt.visible_characters = 1
#	elif global.ammo > 10 or global.ammo < 100:
#		$ammo_txt.visible_characters = 2
#	elif global.ammo > 100 or global.ammo < 999:
#		$ammo_txt.visible_characters = 3
	
	
#	tween.interpolate_property(health_under, "value", health_under.value, global.health, 1.0, Tween.TRANS_LINEAR, Tween.EASE_OUT)
#	tween.start()

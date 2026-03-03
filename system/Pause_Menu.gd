extends Node2D

onready var all_buttons = [
	$button1,
	$button2,
	$button3
]
onready var selected_button = $button1
var select_index = 1

func animate_button():
	for i in all_buttons.size():
		all_buttons
		
	selected_button.position.x
func update_select_button_based_on_index():
	if select_index == 1:
		selected_button == $button1
	elif select_index == 2:
		selected_button = $button2
	elif select_index == 3:
		selected_button = $button3

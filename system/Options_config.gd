extends Node

var update_settings = true

var vsync = false
var fullscreen = false
var multithreading = false

func _physics_process(delta: float) -> void:
	if update_settings:
		OS.vsync_enabled = vsync
		OS.window_fullscreen = fullscreen
		update_settings = false
		

extends CPUParticles2D

# CHANGED EMISSION_SHAPE DEATH_EFFECT FROM 32 TO 20
# CHANGED EMISSION_SHAPE CPUPARTICLES FROM 32 TO 20

# CHANGED DEATH_EFFECT AMOUNT FROM 32 TO 8
# CHANGED CPU_PARTICLES2D AMOUNT FROM 16 TO 6

# CHANGED SPRITE SCALE 8,8 TO 5,5
# TO REDUCE VISUAL OVERLOAD
# THEY JUST WONT STOP COMPLAINING

func _ready() -> void:
	process_priority = 100
	emitting = true
	$CPUParticles2D.emitting = true

	
	
func _physics_process(delta: float) -> void:
	yield(get_tree(). create_timer(0.008), "timeout")
	$CPUParticles2D/Sprite.hide()
	if emitting == false and $CPUParticles2D.emitting == false:
		queue_free()

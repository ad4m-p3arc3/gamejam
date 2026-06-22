extends CharacterBody2D


var SPEED = 300.0
var JUMP_VELOCITY = -400.0
var gravity = 0.1
var attatckDmg = 20

#"increased jump speed", "decreased jump speed", "increase gravity", "double damage", "die instantly lol"

func _physics_process(delta: float) -> void:
	
	# Add the gravity.
	if not is_on_floor():
		velocity.y += 10
	

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	if Globals.selectedIndex == 0:
		JUMP_VELOCITY = -600
	elif Globals.selectedIndex == 1:
		JUMP_VELOCITY = -200
	#elif Globals.selectedIndex == 2:
		
	
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

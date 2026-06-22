extends Sprite2D

# 1. Define the number of slices on your wheel and their options
@export var slice_count: int = 7
@export var options: Array[String] = ["increased jump speed", "decreased jump speed", "increase gravity", "double damage", "die instantly lol", "runspeed increased", "enemy amount increased"]
@onready var reset_button: TextureButton = $"../ResetButton"

# 2. Spinning variables
@onready var wheel = self
var is_spinning: bool = false

# 3. Spin settings
var total_revolutions: int = 5       # Number of full spins
var spin_duration: float = 3.0      # Duration of the spin in seconds

func _ready() -> void:
	$"../SpinButton".pressed.connect(_on_spin_button_pressed)

func _on_spin_button_pressed() -> void:
	if is_spinning:
		return
	
	is_spinning = true
	$"../SpinButton".disabled = true
	
	# Calculate target logic
	var slice_angle: float = 360.0 / slice_count
	var random_slice_index: int = randi() % slice_count
	
	# Add a random offset so the flapper stops at random spots within a slice
	var random_offset: float = randf_range(-slice_angle / 2, slice_angle / 2)
	
	# Calculate the final degrees
	var target_degrees: float = (random_slice_index * slice_angle) + random_offset
	# Force multiple full spins for visual flair
	var final_rotation: float = (total_revolutions * 360.0) + target_degrees
	
	# Set up Tween for smooth rotation
	var tween = create_tween()
	# Spin from 0 to final_rotation, ease out at the end so it slows down naturally
	tween.tween_property(wheel, "rotation_degrees", final_rotation, spin_duration).set_trans(Tween.TRANS_QUART).set_ease(Tween.EASE_OUT)
	
	# Wait for Tween to finish
	await tween.finished
	
	# Normalize rotation back to a 0-360 range using modulo to prevent overflow
	var normalized_degrees: float = fmod(wheel.rotation_degrees, 360.0)
	
	# Determine which slice it landed on
	var final_index: int = floor(normalized_degrees / slice_angle)
	print("Landed on: ", options[final_index])
	
	Globals.selectedIndex = final_index
	
	print("global selected index = ", final_index)
	
	# Re-enable the button
	is_spinning = false
	$"../SpinButton".disabled = false


func _on_reset_button_pressed() -> void:
	rotation = 0.0
	get_tree().change_scene_to_file("res://world.tscn")

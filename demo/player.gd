extends CharacterBody2D
## Simple platformer player. Contains a few deliberate problems for AI Dash to find.

@export var speed := 220.0
@export var jump_velocity := -380.0

var gravity: float = ProjectSettings.get_setting("physics/2d/default_gravity")


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += gravity * delta

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity

	# "move_left"/"move_right" are not in the Input Map yet.
	var direction := Input.get_axis("move_left", "move_right")
	velocity.x = direction * speed if direction else move_toward(velocity.x, 0, speed)

	move_and_slide()
	# TODO: add coyote time and jump buffering

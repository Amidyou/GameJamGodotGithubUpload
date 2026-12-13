
extends CharacterBody2D

@onready var difficulty_menu = get_node("Camera2D/MainMenu/Cranck")
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var Can_Double_jump: bool = true

var random_move: int
var random_delay: float = 2.0
var random_timer: float = 0.0

var action_timer: float = 0.0
var action_duration: float = 0.0
var isAttacking = false


func _ready():
	randomize()


func random_movement():
	random_move = randi_range(1, 20)

	action_duration = randf_range(0.2, min(0.6, random_delay * 0.7))
	action_timer = action_duration

	if random_move <= 7:
		velocity.x = -SPEED # Walk left

	elif random_move <= 9:
		velocity.x = SPEED # Walk right

	elif random_move <= 12:
		velocity.x = 0 # Jump only
		if is_on_floor():
			velocity.y = JUMP_VELOCITY

	elif random_move <= 18:
		velocity.x = -SPEED # Jump + walk left
		if is_on_floor():
			velocity.y = JUMP_VELOCITY

	else:
		velocity.x = SPEED # Jump + walk right
		if is_on_floor():
			velocity.y = JUMP_VELOCITY


func _physics_process(delta: float) -> void:

	# Get difficulty
	var difficulty: int = clampi(int(difficulty_menu.dificulty), 1, 11)

	# Gravity
	if not is_on_floor():
		velocity += get_gravity() * delta

	if is_on_floor():
		Can_Double_jump = true

	# Calculate random movement delay
	random_delay = lerpf(2.0, 0.7, float(difficulty - 1) / 10.0)

	# Random movement
	if difficulty > 1:

		random_timer -= delta
		action_timer -= delta

		# Choose a new random action
		if random_timer <= 0:
			random_movement()
			random_timer = random_delay

		# Stop when the action expires
		if action_timer <= 0:
			velocity.x = 0

	else:
		# No random movement at difficulty 1
		velocity.x = 0
		random_timer = 0
		action_timer = 0

	# Keyboard controls (disabled at difficulty 11)
	if difficulty < 11:

		# Normal jump
		if Input.is_action_just_pressed("jump") and is_on_floor():
			velocity.y = JUMP_VELOCITY

		# Extra mid-air jump
		if Input.is_action_just_pressed("down") and not is_on_floor():
			velocity.y -= JUMP_VELOCITY

		if Input.is_action_just_pressed("jump") and not is_on_floor() and Can_Double_jump:
			velocity.y = JUMP_VELOCITY
			Can_Double_jump = false

		# Keyboard movement
		var direction := Input.get_axis("move_left", "move_right")
		if direction > 0:
			animated_sprite.flip_h = false
		elif direction < 0:
			animated_sprite.flip_h = true

		if direction and isAttacking == false:
			velocity.x = direction * SPEED
			$AnimatedSprite2D.play("idle")
		if Input.is_action_just_pressed("attack"):
			$AnimatedSprite2D.play("Attack")
			isAttacking = true
			$AttackArea/CollisionShape2D.disabled = false
	move_and_slide()


func _on_animated_sprite_2d_animation_finished():
	if $AnimatedSprite2D.animation == "Attack":
		$AttackArea/CollisionShape2D.disabled = true
		isAttacking = false

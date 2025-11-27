extends CharacterBody2D

class_name Panda

@export var ground: TileMapLayer = null

# Player movement constants
const BASE_SPEED = 300.0
const JUMP_VELOCITY = -400.0
const ACCELERATION = 1500.0
const FRICTION = 1200.0

var speed = BASE_SPEED

# Get the gravity from the project settings to be synced with RigidBody nodes
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

# Player state
var is_facing_right = true
var can_interact = false
var current_interactable = null
var active = false
var is_rolling = false
var roll_time = 0.35
var roll_speed = 500
var roll_timer = 0.0
var roll_boost = 250  # impulso inicial extra

@onready var sprite = $Sprite2D
@onready var animation_player = $AnimationPlayer
@onready var interaction_area = $InteractionArea
@onready var collision_normal = $CollisionNormal
@onready var collision_roll = $CollisionRoll

func _ready():
	# Connect interaction area signals
	interaction_area.area_entered.connect(_on_interaction_area_entered)
	interaction_area.area_exited.connect(_on_interaction_area_exited)

func _physics_process(delta):
	if not active:
		return
		
	var atlas_coords = null

	if (ground != null):
		var cell = ground.local_to_map(global_position + Vector2(0, 17))

		atlas_coords = ground.get_cell_atlas_coords(cell)

	if is_rolling:
		roll_timer -= delta

		if is_facing_right:
			velocity.x = roll_speed
		else:
			velocity.x = -roll_speed

		if roll_timer <= 0:
			is_rolling = false
			exit_roll_collider()  # voltar ao normal

		move_and_slide()
		return

	update_speed_based_on_tile(atlas_coords)
	handle_gravity(delta)
	handle_input(atlas_coords)
	handle_movement(delta)
	handle_animation()
	move_and_slide()

	if position.y > 1000:
		respawn()


func handle_gravity(delta):
	# Add the gravity
	if not is_on_floor():
		velocity.y += gravity * delta

func handle_input(atlas_coords):
	if Input.is_action_just_pressed("roll") and atlas_coords.y != 2:
		start_roll()

	if Input.is_action_just_pressed("interact") and can_interact and current_interactable:
		current_interactable.interact()


func update_speed_based_on_tile(atlas_coords):
	if atlas_coords != null and atlas_coords.y == 2:
		speed = BASE_SPEED * 0.05
	else:
		speed = BASE_SPEED

func handle_movement(delta):
	# Get the input direction
	var direction = Input.get_axis("move_left", "move_right")
	
	# Apply movement
	if direction != 0:
		velocity.x = move_toward(velocity.x, direction * speed, ACCELERATION * delta)
		# Update facing direction
		if direction > 0:
			is_facing_right = true
		elif direction < 0:
			is_facing_right = false
	else:
		velocity.x = move_toward(velocity.x, 0, FRICTION * delta)
	
	# Flip sprite based on direction
	sprite.flip_h = not is_facing_right

func handle_animation():
	if not is_on_floor():
		if velocity.y < 0:
			play_animation("jump")
		else:
			play_animation("fall")
	elif abs(velocity.x) > 10:
		play_animation("run")
	else:
		play_animation("idle")
		

func respawn():
	position = Vector2(100, 100)
	velocity = Vector2.ZERO


func play_animation(anim_name: String):
	if animation_player.current_animation != anim_name:
		animation_player.play(anim_name)

func _on_interaction_area_entered(area):
	if area.has_method("interact"):
		can_interact = true
		current_interactable = area
		# Show interaction prompt (you can add UI here later)
		print("Press E to interact")

func _on_interaction_area_exited(area):
	if area == current_interactable:
		can_interact = false
		current_interactable = null
		# Hide interaction prompt
		print("Interaction ended")

func start_roll():
	if not is_on_floor() or is_rolling:
		return

	is_rolling = true
	roll_timer = roll_time

	# Velocidade base do roll
	if is_facing_right:
		velocity.x = roll_speed
	else:
		velocity.x = -roll_speed

	# IMPULSO EXTRA
	if is_facing_right:
		velocity.x += roll_boost
	else:
		velocity.x -= roll_boost

	# Entrar na forma "esticada"
	enter_roll_collider()

	play_animation("roll")
	
func enter_roll_collider():
	collision_normal.disabled = true
	collision_roll.disabled = false

func exit_roll_collider():
	collision_normal.disabled = false
	collision_roll.disabled = true

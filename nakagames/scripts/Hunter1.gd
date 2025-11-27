extends CharacterBody2D

@export var speed: float = 60.0
@export var wait_time: float = 0.5
@export var left_limit: float = 3978.0
@export var right_limit: float = 4272.0
@export var arrow_spawner_x: float = 4272.0
@export var arrow_spawner_y: float = 300.0
@export var arrow_scene: PackedScene
@export var break_tilemap: TileMapLayer = null
@export var tiles_to_break: Array[Vector2i] = [Vector2i(277, 18), Vector2i(277, 19)]

var direction: int = 1  # 1 = right, -1 = left
var waiting: bool = false
var can_shoot: bool = true
var is_dead: bool = false

@onready var sprite = $Sprite2D

func _physics_process(delta):
	if is_dead:
		return

	if waiting:
		return

	# Aplica movimento horizontal
	velocity.x = direction * speed
	move_and_slide()

	# Inverte se chegar aos limites
	if global_position.x > right_limit:
		turn_around(-1)
		shoot_arrow()
	elif global_position.x < left_limit:
		turn_around(1)

func turn_around(new_dir: int):
	if is_dead:
		return

	direction = new_dir
	sprite.flip_h = (direction < 0)
	waiting = true
	await get_tree().create_timer(wait_time).timeout
	waiting = false

func shoot_arrow():
	if is_dead:
		return

	if not can_shoot:
		return

	can_shoot = false
	var arrow = arrow_scene.instantiate()
	arrow.global_position.x = arrow_spawner_x
	arrow.global_position.y = arrow_spawner_y
	arrow.direction = direction
	get_tree().current_scene.add_child(arrow)

	await get_tree().create_timer(1.0).timeout  # cooldown
	can_shoot = true
	
func _on_body_entered(body):
	if is_dead:
		return

	if body.is_in_group("player"):
		var player_bottom = body.global_position.y + body.get_node("CollisionShape2D").shape.get_rect().size.y / 2
		var hunter_top = global_position.y - 10 

		if player_bottom < hunter_top:
			die()
		else:
			body.respawn()

func die():
	is_dead = true
	can_shoot = false

	$AnimatedSprite2D.play("dead")
	await get_tree().create_timer(0.5).timeout

	if break_tilemap != null and tiles_to_break.size() > 0:
		for cell in tiles_to_break:
			break_tilemap.erase_cell(cell)

	queue_free()

extends Node2D

class_name Level

# Level management
@onready var player = $Polar
@onready var ground = $TileMapLayerGround
@onready var camera = $Camera2D

signal level_completed

func _ready():
	player.active = true
	camera.enabled = true
	var hunter1 = get_node("Hunter1")
	hunter1.break_tilemap = $"TileMapLayerGround"

func _process(delta):
	if player:
		camera.global_position = player.global_position
	var tile_coords = ground.local_to_map(player.position)
	if tile_coords.y < 25 and tile_coords.x > 175:
		break_area(Vector2i(187, 20), Vector2i(199, 25))

func break_area(start: Vector2i, end: Vector2i):
	for x in range(start.x, end.x + 1):
		for y in range(start.y, end.y + 1):
			ground.erase_cell(Vector2i(x, y))

func complete_level():
	level_completed.emit()
	print("Level completed!")

func _on_goal_flag_player_entered_goal():
	complete_level()
	
func _on_level_completed():
	print("On Level completed!")
	get_tree().change_scene_to_file("res://scenes/LevelTransition.tscn")

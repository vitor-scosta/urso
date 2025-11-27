extends Node2D

@onready var player1 = $Polar
@onready var player2 = $Panda
@onready var camera = $Camera2D

signal level_completed

var current_player: Node = null

func _ready():
	# Começa com o Player1 ativo
	current_player = player1
	player1.active = true
	player2.active = false
	player1.ground = $"TileMapLayerGround"
	player2.ground = $"TileMapLayerGround"
	
	camera.enabled = true
	
	# Deixa o Player2 invisível
	player2.visible = false

func _input(event):
	if event.is_action_pressed("swap_player"): # você vai criar isso no Input Map
		swap_players()

func _process(delta):
	if current_player:
		camera.global_position = current_player.global_position


func swap_players():
	# Decide quem está inativo
	var next_player = player2 if current_player == player1 else player1

	# Coloca o novo player na mesma posição
	next_player.global_position = current_player.global_position

	# Ativa/desativa
	current_player.active = false
	next_player.active = true

	# Esconde/mostra
	current_player.visible = false
	next_player.visible = true

	# Atualiza referência
	current_player = next_player

func complete_level():
	level_completed.emit()
	print("Level completed!")

func _on_goal_flag_player_entered_goal():
	complete_level()
	
func _on_level_completed():
	print("On Level completed!")
	get_tree().change_scene_to_file("res://scenes/MainMenu.tscn")

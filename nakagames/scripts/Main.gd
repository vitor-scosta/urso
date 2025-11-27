extends Node2D

class_name Main

# Game state management
var game_started = false
var puzzle_solved = false
var bear_revived = false

# UI elements
@onready var ui_layer = $UILayer
@onready var game_title = $UILayer/GameTitle
@onready var instructions = $UILayer/Instructions
@onready var puzzle_counter = $UILayer/PuzzleCounter

@onready var pause_menu = $UILayer/PauseMenu
@onready var resume_button = $UILayer/PauseMenu/Panel/VBoxContainer/ResumeButton
@onready var main_menu_button = $UILayer/PauseMenu/Panel/VBoxContainer/MainMenuButton

# Game objects
@onready var level = $Level1
@onready var player = $Level1/Polar

func _ready():
	setup_game()
	show_game_start()
	resume_button.pressed.connect(_on_resume_pressed)
	main_menu_button.pressed.connect(_on_main_menu_pressed)

func setup_game():
	# Initialize game state
	game_started = true

func show_game_start():
	print("🎮 Welcome to Bear Revival Quest!")
	print("📖 Story: A brave adventurer must solve ancient puzzles")
	print("   with the help of scientists to bring a legendary bear back to life!")
	print("")
	print("🎯 Your mission:")
	print("   1. Explore the level and collect all puzzle pieces")
	print("   2. Talk to the scientist for guidance")
	print("   3. Help revive the ancient bear!")
	print("")
	print("🎮 Controls:")
	print("   - WASD or Arrow Keys: Move")
	print("   - Space: Jump")
	print("   - E: Interact with NPCs and objects")
	print("")
	print("🚀 Good luck, adventurer!")

func _on_bear_revival_triggered():
	print("🔬 The revival process has begun...")

func _on_bear_revived():
	bear_revived = true
	print("🎉 SUCCESS! The bear has been brought back to life!")
	print("🏆 Congratulations! You have completed Bear Revival Quest!")
	
	# Show victory screen
	show_victory_screen()

func _on_celebration_finished():
	print("✨ Thank you for playing Bear Revival Quest!")
	print("🔄 Press R to restart or close the game.")

func _on_level_completed():
	if bear_revived:
		print("🎊 Quest Complete! The bear lives again!")

func show_victory_screen():
	# Create a simple victory message
	print("")
	print("🏆          QUEST COMPLETED!          🏆")
	print("🐻 The ancient bear Bruno has been revived!")
	print("🧪 Thanks to your puzzle-solving skills")
	print("   and the scientist's knowledge,")
	print("   magic has returned to the world!")

func _input(event):
	if event.is_action_pressed("ui_cancel"):
		_toggle_pause_menu()
	elif event is InputEventKey and event.keycode == KEY_R:
		if bear_revived:
			get_tree().reload_current_scene()

func _toggle_pause_menu():
	if pause_menu.visible:
		get_tree().paused = false
		pause_menu.visible = false
	else:
		get_tree().paused = true
		pause_menu.visible = true

func _on_resume_pressed():
	get_tree().paused = false
	pause_menu.visible = false

func _on_main_menu_pressed():
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/MainMenu.tscn")

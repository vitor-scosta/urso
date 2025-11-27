extends Control

func _ready():
	# Mensagem opcional
	if has_node("Message"):
		$Message.text = "Level 1 concluído!"

	# Conectar botão
	if has_node("ContinueButton"):
		$ContinueButton.pressed.connect(_on_continue_pressed)


func _on_continue_pressed():
	# Troca para o Level 2
	get_tree().change_scene_to_file("res://scenes/Level2.tscn")

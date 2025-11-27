extends Area2D

signal player_entered_goal

func _ready():
	$AnimatedSprite2D.play("flags")  # toca a animação automaticamente

func _on_body_entered(body):
	if body.name == "Polar":
		emit_signal("player_entered_goal")

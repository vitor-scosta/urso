extends Area2D

@export var speed: float = 400.0
var direction: int = -1  # 1 = direita, -1 = esquerda

func _ready():
	if direction == 1:
		$Sprite2D.flip_h = true

func _physics_process(delta):
	position.x += speed * direction * delta

	# se sair da tela, remove
	if position.x < 3000 or position.x > 5000:
		queue_free()

func _on_body_entered(body):
	# Quando colidir com o jogador
	if body.is_in_group("player"):
		body.respawn()
		queue_free()
		return

	# Quando colidir com o chão / blocos
	if body.is_in_group("ground") or body.is_in_group("tilemap"):
		speed = 0
		await get_tree().create_timer(1.0).timeout
		queue_free()

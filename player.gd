extends Area2D

signal hit

@export var speed = 300 # How fast the player will move (pixels/sec).
var screen_size # Size of the game window.

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Importa o tamanho da tela 
	screen_size = get_viewport_rect().size
	add_to_group("player")
	hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
# Define o que o jogador fará, chamada a cada quadro
func _process(delta: float) -> void:
	$AnimatedSprite2D.visible = true
	$AnimatedSprite2D.animation = "walk"
	
	var velocity = Vector2.ZERO # The player's movement vector.
	if Input.is_action_pressed("move_right"):
		velocity.x += 1
	if Input.is_action_pressed("move_left"):
		velocity.x -= 1
	if Input.is_action_pressed("move_down"):
		velocity.y += 1
	if Input.is_action_pressed("move_up"):
		velocity.y -= 1

	if velocity.length() > 0:
		velocity = velocity.normalized() * speed
		$AnimatedSprite2D.play()
	else:
		$AnimatedSprite2D.stop()
		
	position += velocity * delta
	position = position.clamp(Vector2.ZERO, screen_size)


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemies"):
		$CollisionShape2D.set_deferred("disabled", true)
		
		set_process(false)
		set_physics_process(false)
		
		$AnimatedSprite2D.visible = false  # opcional, para esconder o sprite animado
		var dead_texture = preload("res://art/nugget.png")
		var dead_sprite = Sprite2D.new()
		dead_sprite.texture = dead_texture
		dead_sprite.position = Vector2.ZERO  # ajusta conforme necessário
		add_child(dead_sprite)

		# Espera 1 segundo antes de continuar
		await get_tree().create_timer(1.0).timeout
		
		set_process(true)
		set_physics_process(true)
		remove_child(dead_sprite)
		hide() # Player disappears after being hit.
		hit.emit()
		# Precisa desivar a colisão do jogador pra que não adicione um hit mais de uma vez 


func start(pos):
	position = pos
	show()
	$CollisionShape2D.disabled = false

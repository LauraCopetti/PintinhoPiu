extends Area2D

signal collected

@export var speed= 200
var direction = Vector2.ZERO

func _ready() -> void:
	add_to_group("corn")
	$AnimatedSprite2D.play()
	direction = Vector2(randf_range(-1,1), randf_range(-1,1)).normalized()


func _process(delta: float) -> void:
	position += direction * speed * delta

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()


func _on_area_entered(area: Area2D) -> void:
	print("entrou on area")
	if area.is_in_group("player"):
		print("Coletou")
		emit_signal("collected")
		queue_free()

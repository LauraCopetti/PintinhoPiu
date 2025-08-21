extends Node

@export var corn_scene: PackedScene
@export var mob_scene: PackedScene


var score
var max_score= 0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass

func game_over() -> void:
	$Musica.stop()
	$OhNo.play()
	$ScoreTimer.stop()
	$MobTimer.stop()
	$CornTimer.stop()

	$HUD.show_game_over(score, max_score)
	
	if(score > max_score):
		max_score = score 
		$HUD.update_max_score(max_score)



func new_game():
	score = 0
	$Musica.play()
	$Player.start($StartPosition.position)
	$StartTimer.start()
	
	$HUD.update_score(score)
	$HUD.show_message_preparo("Prepare-se")
	

func _on_mob_timer_timeout() -> void:
	var mob = mob_scene.instantiate()
	
	if($MobTimer.wait_time >= 0.5):
		$MobTimer.wait_time += -0.1;
		print($MobTimer.wait_time);

	# spawn mob...
	var mob_spawn_location = $MobPath/MobSpawnLocation
	mob_spawn_location.progress_ratio = randf()
	mob.position = mob_spawn_location.position
	var direction = mob_spawn_location.rotation + PI / 2 + randf_range(-PI / 4, PI / 4)
	mob.rotation = direction
	var velocity = Vector2(randf_range(150.0, 250.0), 0.0)
	mob.linear_velocity = velocity.rotated(direction)

	add_child(mob)


func _on_corn_collected():
	score += 1
	$HUD.update_score(score)


func _on_start_timer_timeout() -> void:
	$MobTimer.start()
	$CornTimer.start()
	$ScoreTimer.start()


func _on_corn_timer_timeout() -> void:
	var corn = corn_scene.instantiate()
	
	var corn_spawn_location = $CornPath/CornSpawnLocation
	corn_spawn_location.progress_ratio = randf()
	corn.position = corn_spawn_location.position

	# conecta sinal de coleta
	corn.connect("collected", Callable(self, "_on_corn_collected"))

	add_child(corn)

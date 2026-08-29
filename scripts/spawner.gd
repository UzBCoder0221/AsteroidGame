extends Node2D

@export var enemy_scene:PackedScene
@export var spawn_interval := 0.4
@export var world_container: Node2D

var timer := 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#process_mode = Node.PROCESS_MODE_PAUSABLE
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	timer += delta
	if timer >= spawn_interval:
		timer = 0.0
		spawn_enemy()


func spawn_enemy():
	var enemy = enemy_scene.instantiate()
	var randr = randf_range(enemy.fall_speed -50, enemy.fall_speed +50)
	var original_fall_speed = enemy.fall_speed
	enemy.fall_speed = randr
	enemy.position = Vector2(randf_range(0, get_viewport_rect().size.x), 0)
	var enemy_scale = 1.0
	#if randr > original_fall_speed:
		#enemy_scale = 1 + (randr / 50) * .2
	#elif randr == original_fall_speed:
		#pass
	#else:
		#enemy_scale = 1 - (randr / 50) * .05
	var offset = randr - original_fall_speed  # ranges roughly -50 to +50
	if offset > 0:
		enemy_scale = 1 + (offset / 50.0) * 0.2   # max offset (50) → 1 + 0.2 = 1.2
	elif offset == 0:
		enemy_scale = 1.0
	else:
		enemy_scale = 1 + (offset / 50.0) * 0.2
	enemy.scale = Vector2(enemy_scale, enemy_scale)
	if enemy_scale < 1.0:
		enemy.modulate = Color(0.7, 0.7, 0.7)
	elif enemy_scale == 1.0:
		enemy.modulate = Color(0.8, 0.8, 0.8)
	else:
		enemy.modulate = Color(1.0, 1.0, 1.0)
	enemy.player_hit.connect(get_tree().current_scene._on_player_hit)
	enemy.missed.connect(get_tree().current_scene._on_enemy_missed)
	world_container.add_child(enemy)

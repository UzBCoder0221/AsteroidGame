extends Node2D


@export var score = 0
@export var difficulty_score = 50
@export var min_spwn_interval = .12

@onready var pause_menu = $PauseMenu
@onready var pause_container = $PauseMenu/Panel/PauseButtons
@onready var game_over_container = $PauseMenu/Panel/GameOverContainer
@onready var pause_menu_panel = $PauseMenu/Panel


var game_over := false
var last_score : int
var paused := false
var decrements_applied := 0
var base_interval := 0.4
var decrement_value = base_interval / 10
var animating_player = false


func _ready() -> void:
	
	var viewport_x = get_viewport_rect().size.x
	var viewport_y = get_viewport_rect().size.y
	$World/TextureRect.size.x = viewport_x
	$World/TextureRect.size.y = viewport_y
	$World/TextureRect.size.y = viewport_y
	$World/TextureRect.position.x = 0
	$World/TextureRect.position.y = 0
	


	pause_container.size.x = viewport_x * .2
	pause_container.scale = Vector2(1.8, 1.8)
	pause_container.position.x = viewport_x / 2 - pause_container.size.x *1.8/2
	pause_container.position.y = viewport_y / 2 - pause_container.size.y*1.8/2
	pause_menu_panel.size.x = viewport_x / 2.6
	pause_menu_panel.size.y = viewport_y / 3
	pause_menu_panel.position.y = viewport_y/2-pause_menu_panel.size.y/2
	pause_menu_panel.position.x = viewport_x/2 - pause_menu_panel.size.x/2

	game_over_container.scale = Vector2(1.4, 1.6)
	game_over_container.position.x = viewport_x / 2 - game_over_container.size.x*1.4/2
	game_over_container.position.y = viewport_y / 2 - game_over_container.size.y*1.6/2

	
#region New Code Region
	$HUD/TouchScreenButtonL.shape.size.y = get_viewport_rect().size.y
	$HUD/TouchScreenButtonR.shape.size.y = get_viewport_rect().size.y
	$HUD/TouchScreenButtonL.shape.size.x = viewport_x/2
	$HUD/TouchScreenButtonR.shape.size.x = viewport_x/2
#endregion


func _process(_delta: float) -> void:
	if game_over:
		return
	$HUD/ScoreLabel.text = "Score: " + str(score)
	increase_difficulty()


func _input(event: InputEvent) -> void:
	if game_over:
		return
	if event.is_action_pressed("ui_cancel"):
		get_tree().paused = !get_tree().paused
		pause_container.visible = get_tree().paused
		pause_menu_panel.visible = get_tree().paused
	if event.is_action_pressed("ui_select") and not get_tree().paused:
		if animating_player:
			return
		$HUD/SkillIndicator.hide()
		animating_player = true
		var player_tween = create_tween()
		player_tween.tween_property($World/Player, "scale", Vector2(.45, .45),.5)
		player_tween.tween_property($World/Player, "scale", Vector2(1.0, 1.0),.5).set_delay(.24)
		player_tween.tween_callback(handle_player_tween_callback).set_delay(3.0)


func handle_player_tween_callback():
	animating_player = false
	$HUD/SkillIndicator.show()


func _on_player_hit():
	game_over = true
	$HUD/ScoreLabel.text = "Game over. Score: " + str(score)
	get_tree().paused = true
	$PauseMenu/Panel/GameOverContainer.show()
	pause_menu_panel.visible = get_tree().paused
	$PauseMenu/Panel/GameOverContainer/GameOverLabel.text = \
							"Game over. Your score is: " + str(score)



func _on_enemy_missed():
	score += 1


func increase_difficulty():
	if score % difficulty_score == 0 and \
			$World/Spawner.spawn_interval - min_spwn_interval > .0001\
										and last_score != score and score!=0:
		$World/Spawner.spawn_interval = base_interval \
										- (decrements_applied * decrement_value)
		last_score = score
		decrements_applied += 1


func _on_resume_pressed() -> void:
	get_tree().paused = false
	pause_container.hide()
	pause_menu_panel.visible = get_tree().paused


func _on_restart_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()


func _on_quit_pressed() -> void:
	get_tree().quit()

extends Area2D

@export var fall_speed = 200
@export var rotation_speed = 2.0
var passed_enemies = 0

signal player_hit
signal missed


func _ready() -> void:
	pass # Replace with function body.



func _process(delta: float) -> void:
	position.y += fall_speed * delta
	if position.y > get_viewport_rect().size.y + 50:
		missed.emit()
		queue_free()



func _physics_process(delta: float) -> void:
	rotation += rotation_speed * delta  # * 1 or -1


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		player_hit.emit()
		queue_free()

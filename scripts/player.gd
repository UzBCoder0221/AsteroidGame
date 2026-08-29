extends CharacterBody2D


@export var speed = 300.0
func _ready() -> void:
	position = Vector2(get_viewport_rect().size.x / 2, get_viewport_rect().size.y)


func _physics_process(_delta: float) -> void:
	var half_width = $CollisionShape2D.shape.size.x / 2
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
	position.x = clamp(position.x, half_width, get_viewport_rect().size.x - half_width)

	move_and_slide()

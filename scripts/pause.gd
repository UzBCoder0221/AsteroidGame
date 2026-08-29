extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()
	process_mode = Node.PROCESS_MODE_WHEN_PAUSED


func _unhandled_input(event: InputEvent) -> void:
	#if event.is_action_pressed("ui_cancel"):
		#get_tree().paused = !get_tree().paused
		#$".".visible = get_tree().paused
		#get_viewport().set_input_as_handled()
	if event.is_action_pressed("ui_cancel"):
		if not $CanvasLayer/VBoxContainer.visible:
			get_tree().paused = true
			print("vsb\t", get_tree().paused)
			$".".visible = true
		else:
			print("ivsb\t", get_tree().paused)
			get_tree().paused = false
			$".".visible = false
	

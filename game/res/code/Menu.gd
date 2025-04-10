extends Node2D

func _on_start_pressed() -> void:
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	
	var reboot_scene = load("res://res/interface/Station.tscn")
	var reboot = reboot_scene.instantiate()
	get_tree().root.add_child(reboot)
	queue_free()

func _on_quit_pressed() -> void:
	get_tree().quit()

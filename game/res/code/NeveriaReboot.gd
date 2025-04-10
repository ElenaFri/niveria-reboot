class_name NeveriaReboot
extends Node

static var app : NeveriaReboot

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("start")
	app = self

	# Lancement de l'introduction narrative
	var intro = load("res://res/code/Introduction.gd").new()
	add_child(intro)


func _on_button_pressed() -> void:
	if !has_node("ConfirmExitDialog"):
		var dialog = ConfirmationDialog.new()
		dialog.title = ""
		dialog.dialog_text = "Voulez-vous vraiment quitter Niveria ?"
		dialog.connect("confirmed", Callable(get_tree(), "quit"))
		dialog.get_label().horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		
		var style = StyleBoxFlat.new()
		style.bg_color = Color("#5E8CA4") 
		style.corner_radius_top_left = 10
		style.corner_radius_top_right = 10
		style.corner_radius_bottom_left = 10
		style.corner_radius_bottom_right = 10
		dialog.add_theme_stylebox_override("panel", style)
		
		add_child(dialog)
		dialog.name = "ConfirmExitDialog"
	
	get_node("ConfirmExitDialog").popup_centered()

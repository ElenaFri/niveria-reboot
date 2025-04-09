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

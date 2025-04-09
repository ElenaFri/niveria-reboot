class_name NeveriaReboot
extends Node

static var app : NeveriaReboot


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("start")
	
	app = self

	await BulleGestion.send_message("Votre manda de 5 ans est arrivé à son therme, 
	il est temps de faire le bilan", false)

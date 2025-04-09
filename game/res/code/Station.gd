class_name Station
extends Node

var structure : String = ""
var palette_couleur : Dictionary = {}
var agencement : Dictionary = {} # zone -> Vector2
var modules : Array[Module] = []

signal station_mise_a_jour()

func set_structure(nouvelle_structure : String) -> void:
	structure = nouvelle_structure
	emit_signal("station_mise_a_jour")

func set_palette(zone : String, couleur : String) -> void:
	palette_couleur[zone] = couleur
	emit_signal("station_mise_a_jour")

func ajouter_module(module : Module) -> void:
	if not modules.has(module):
		modules.append(module)
		emit_signal("station_mise_a_jour")

func definir_agencement(zone : String, position : Vector2) -> void:
	agencement[zone] = position
	emit_signal("station_mise_a_jour")

func reset_station() -> void:
	structure = ""
	palette_couleur.clear()
	agencement.clear()
	modules.clear()
	emit_signal("station_mise_a_jour")

func get_score_confort() -> int:
	var score = 0
	for module in modules:
		score += module.confort
	return score

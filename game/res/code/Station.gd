class_name Station
extends Node

# === INFOS GÉNÉRALES ===

# Type d’architecture choisi pour la base (ex : "modulaire", "souterraine")
var structure : String = ""

# Dictionnaire des couleurs utilisées par zone (ex : {"réfectoire": "bois clair"})
var palette_couleur : Dictionary = {}

# Dictionnaire d’agencement des modules sur la carte (zone -> position)
var agencement : Dictionary = {}

# Liste des modules installés dans la station (objets de type Module)
var modules : Array[Module] = []

# Signal émis à chaque modification : utile pour mettre à jour l’interface
signal station_mise_a_jour()


# === MÉTHODES DE MODIFICATION DE LA STATION ===

func _ready() -> void:
	var confort : Label = NeveriaReboot.app.get_node("confort")
	confort.text = "123"# str(get_score_confort())
	print(get_score_confort())


# Définir la structure générale de la station
func set_structure(nouvelle_structure : String) -> void:
	structure = nouvelle_structure
	emit_signal("station_mise_a_jour")


# Choisir la couleur principale d'une zone
func set_palette(zone : String, couleur : String) -> void:
	palette_couleur[zone] = couleur
	emit_signal("station_mise_a_jour")


# Ajouter un module à la station (si pas déjà présent)
func ajouter_module(module : Module) -> void:
	if not modules.has(module):
		modules.append(module)
		var confort : Label = NeveriaReboot.app.get_node("confort")
		confort.text = str(get_score_confort())
	
	emit_signal("station_mise_a_jour")


# Définir l’emplacement d’une zone sur la carte (ex: labo -> (2, 3))
func definir_agencement(zone : String, position : Vector2) -> void:
	agencement[zone] = position
	emit_signal("station_mise_a_jour")


# Remettre la station à zéro (utilisé au début ou pour recommencer)
func reset_station() -> void:
	structure = ""
	palette_couleur.clear()
	agencement.clear()
	modules.clear()
	emit_signal("station_mise_a_jour")


# === MÉTHODE D'ÉVALUATION ===

# Calculer le score de confort actuel de la station
func get_score_confort() -> int:
	var score = 0
	for module in modules:
		score += module.confort
	return score

func get_budget_total() -> int:
	var budget = 0
	for module in modules:
		budget += module.cout
	return budget


# Calculer le niveau total de bruit de la station
func get_bruit_total() -> int:
	var bruit = 0
	for module in modules:
		bruit += module.bruit
	return bruit

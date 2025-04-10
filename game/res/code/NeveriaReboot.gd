class_name NeveriaReboot
extends Node

static var app : NeveriaReboot

var station : Station

func _ready() -> void:
	app = self
	
	# Étape 1 : Créer une nouvelle station vide
	station = Station.new()
	add_child(station)

	station.reset_station() # Nettoie au cas où

	# Étape 2 : (optionnel) définir une structure par défaut
	station.set_structure("Architecture modulaire")

	# Étape 3 : lancer une action pour interagir avec le joueur
	lancer_action_creation()
	

func lancer_action_creation() -> void:
	var action := Action.new()
	add_child(action)

	var questions : Array[String] = [
		"Quel est le besoin le plus urgent de votre équipe ?",
		"Quel type d’ambiance voulez-vous favoriser ?"
	]

	# Construction explicite des sous-listes typées
	var reponses : Array = []
	reponses.append(["Repos", "Activité physique", "Travail scientifique"] as Array[String])
	reponses.append(["Intimité", "Cohésion de groupe", "Performance"] as Array[String])

	# Lancer l'action avec callback
	action.init(station, questions, reponses, Callable(self, "_on_module_choisi"))



# Appelé après l'action : affiche le module ajouté
func _on_module_choisi() -> void:
	print("Création initiale terminée.")
	print("Modules installés :")

	for module in station.modules:
		print("- ", module.nom)

	print("Score de confort :", station.get_score_confort())

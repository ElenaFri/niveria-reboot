class_name NeveriaReboot
extends Node

static var app : NeveriaReboot

var station : Station
var audioplayer : AudioStreamPlayer

func _ready() -> void:
	app = self
	
	# Étape 1 : Créer une nouvelle station vide
	station = Station.new()
	add_child(station)

	station.reset_station() # Nettoie au cas où
	
	audioplayer = get_node("AudioStreamPlayer")
	add_child(audioplayer)
	audioplayer.play()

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

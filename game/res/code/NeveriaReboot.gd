class_name NeveriaReboot
extends Node

static var app : NeveriaReboot

var station : Station
var audioplayer : AudioStreamPlayer

func _ready() -> void:
	app = self
	var intro : Introduction = Introduction.new()
	intro.start_intro()




func game_start() -> void:
	# Étape 1 : Créer une nouvelle station vide
	station = Station.new()
	add_child(station)

	station.reset_station() # Nettoie au cas où
	
	audioplayer = get_node("AudioStreamPlayer")
	add_child(audioplayer)
	audioplayer.play()

	# Étape 2 : définir une structure par défaut
	station.set_structure("Architecture modulaire")

	# Étape 3 : lancer les actions
	lancer_action_creation()

func lancer_action_creation() -> void:
	var action := Action.new()
	add_child(action)

	var questions : Array[String] = [
		"Quel est le besoin le plus urgent de votre équipe ?",
		"Quel type d’ambiance voulez-vous favoriser ?"
	]

	var reponses : Array = []
	reponses.append(["Repos", "Activité physique", "Travail scientifique"] as Array[String])
	reponses.append(["Intimité", "Cohésion de groupe", "Performance"] as Array[String])

	action.init(station, questions, reponses, Callable(self, "_on_module_choisi"))

func lancer_action_choose() -> void:
	var action := Action.new()
	add_child(action)
	
	var questions : Array[String] = [
		"Quel zone souhaitez-vous améliorer ?"
	]
	
	var reponses : Array = []
	reponses.append(["Dortoir", "Cuisine"] as Array[String])
	
	action.init(station, questions, reponses, Callable(self, "_on_zone_choisi"))

func lancer_action_dortoir() -> void:
	var action := Action.new()
	add_child(action)
	
	var questions : Array[String] = [
		"Le dortoir est peu confortable. Que voulez-vous améliorer ?",
		"Quelle couleur choisir pour l'ambiance ?"
	]
	
	var reponses : Array = []
	reponses.append([
		"6 lits bien espacés (Coût: 300, Confort: +6)",
		"Ajouter des cloisons (Coût: 100, Confort: +10)",
		"Rideaux thermiques (Coût: 150, Confort: +15)",
		"Tableau + tapis (Coût: 130, Confort: +8)"
	] as Array[String])

	reponses.append([
		"Bleu pastel (Confort: +2)",
		"Beige doux (Confort: +4)",
		"Gris froid (Confort: -3)",
		"Jaune vif (Confort: +8)"
	] as Array[String])

	action.init(station, questions, reponses, Callable(self, "_on_dortoir_amenage"))


func lancer_action_cuisine() -> void:
	var action := Action.new()
	add_child(action)
	
	var questions : Array[String] = [
		"La cuisine est peu agréable. Que voulez-vous améliorer ?",
		"Quelle couleur choisir pour l'ambiance ?"
	]
	
	var reponses : Array = []
	reponses.append([
		"Installer des plans de travail inox (Coût: 200, Confort: +15)",
		"Ajouter une hotte + ventilation (Coût: 150, Confort: +12)",
		"Mettre des tables espacées (Coût: 100, Confort: +10)",
		"Ajouter des plantes/posters food (Coût: 80, Confort: +6)",
		"Installer un sol carrelé facile à laver (Coût: 120, Confort: +10)",
		"Ajouter une lumière chaude au plafond (Coût: 70, Confort: +5)"
	] as Array[String])

	reponses.append([
		"Jaune doux (Confort: +4)"
	] as Array[String])

	action.init(station, questions, reponses, Callable(self, "_on_cuisine_amenage"))


# === CALLBACKS ===

func _on_module_choisi() -> void:
	print("Création initiale terminée.")
	print("Choix principales/secondaires installés :")

	for module in station.modules:
		print("- ", module.nom, " (Confort : ", module.confort, ", Coût : ", module.cout, ")")

	print("Score de confort :", station.get_score_confort())
	lancer_action_choose()

func _on_zone_choisi() -> void:
	print("Zone choisie")
	
	lancer_action_dortoir()

func _on_dortoir_amenage() -> void:
	print("Le dortoir a été aménagé selon vos choix.")
	var cout_total := 0
	print("Modules actuels :")
	
	for module in station.modules:
		print("- ", module.nom, " (Confort : ", module.confort, ", Coût : ", module.cout, ")")
		cout_total += module.cout

	print("Score de confort :", station.get_score_confort())
	print("Coût total des modules :", cout_total)
	lancer_action_cuisine()


func _on_cuisine_amenage() -> void:
	print("La cuisine a été aménagée selon vos choix.")
	var cout_total := 0
	print("Modules actuels :")
	
	for module in station.modules:
		print("- ", module.nom, " (Confort : ", module.confort, ", Coût : ", module.cout, ")")
		cout_total += module.cout

	print("Score de confort :", station.get_score_confort())
	print("Coût total des modules :", cout_total)


func _on_button_pressed() -> void:
	if !has_node("ConfirmExitDialog"):
		audioplayer = AudioStreamPlayer.new()
		audioplayer = get_node_or_null("AudioStreamPlayerEnd")
		add_child(audioplayer)
		audioplayer.play()
	
		var dialog = ConfirmationDialog.new()
		dialog.title = ""
		dialog.dialog_text = " Voulez-vous vraiment quitter Niveria ? "
		dialog.connect("confirmed", Callable(get_tree(), "quit"))
		dialog.get_label().horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		
		var style = StyleBoxFlat.new()
		style.bg_color = Color("#002446") 
		style.corner_radius_top_left = 10
		style.corner_radius_top_right = 10
		style.corner_radius_bottom_left = 10
		style.corner_radius_bottom_right = 10
		dialog.add_theme_stylebox_override("panel", style)
		
		var button_style = StyleBoxFlat.new()
		button_style.bg_color = Color("#ff3131")
		button_style.content_margin_left = 20
		button_style.content_margin_right = 20
		
		dialog.get_ok_button().add_theme_stylebox_override("normal", button_style)
		dialog.get_cancel_button().add_theme_stylebox_override("normal", button_style)
		dialog.get_ok_button().add_theme_color_override("font_color", Color.WHITE)
		dialog.get_cancel_button().add_theme_color_override("font_color", Color.WHITE)
		
		dialog.get_ok_button().mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		dialog.get_cancel_button().mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		
		add_child(dialog)
		dialog.name = "ConfirmExitDialog"
	
		get_node("ConfirmExitDialog").popup_centered()

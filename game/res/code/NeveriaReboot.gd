class_name NeveriaReboot
extends Node

static var app : NeveriaReboot

var station : Station
var audioplayer : AudioStreamPlayer


func _ready() -> void:
	app = self
	var intro : Introduction = Introduction.new()
	intro.start_intro()

	audioplayer = get_node("AudioStreamPlayerStart")
	audioplayer.play()


func game_start() -> void:
	station = Station.new()
	add_child(station)
	station.reset_station()
	station.set_structure("Architecture modulaire")

	lancer_action_creation()


func lancer_action_creation() -> void:
	var action := Action.new()
	add_child(action)

	var questions : Array[String] = [
		"Quel est le besoin principal à couvrir en premier ?",
		"Quel environnement souhaitez-vous instaurer ?"
	]

	var reponses : Array = []
	reponses.append([
		"Repos (pour améliorer la récupération mentale et physique)",
		"Activité physique (pour maintenir la forme)",
		"Travail scientifique (priorité à la recherche)"
	] as Array[String])

	reponses.append([
		"Intimité (calme, retrait personnel)",
		"Cohésion de groupe (partage, lien social)",
		"Performance (efficacité, rendement)"
	] as Array[String])

	action.init(station, "Module de base", questions, reponses, Callable(self, "_on_module_choisi"))


func lancer_action_dortoir() -> void:
	var action := Action.new()
	add_child(action)

	var questions : Array[String] = [
		"Quel aménagement pour le confort du dortoir ?",
		"Quel choix de décoration ou ambiance visuelle ?"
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

	action.init(station, "Dortoir", questions, reponses, Callable(self, "_on_dortoir_amenage"))


func lancer_action_cuisine() -> void:
	var action := Action.new()
	add_child(action)

	var questions : Array[String] = [
		"Quel équipement ou aménagement souhaitez-vous ajouter à la cuisine ?",
		"Quelle ambiance lumineuse ou ton général ?"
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
		"Jaune doux (Confort: +4)",
		"Gris froid (Confort: -3)",
		"Blanc éclatant (Confort: +1)"
	] as Array[String])

	action.init(station, "Cuisine", questions, reponses, Callable(self, "_on_cuisine_amenage"))


# === CALLBACKS ===

func _on_module_choisi() -> void:
	print("Module principal initial sélectionné.")
	for module in station.modules:
		print("- ", module.nom, " (Confort : ", module.confort, ", Coût : ", module.cout, ")")
	print("Score de confort :", station.get_score_confort())

	lancer_action_dortoir()


func _on_dortoir_amenage() -> void:
	print("Dortoir aménagé.")
	var cout_total := 0
	for module in station.modules:
		print("- ", module.nom, " (Confort : ", module.confort, ", Coût : ", module.cout, ")")
		cout_total += module.cout

	print("Score de confort :", station.get_score_confort())
	print("Coût total :", cout_total)

	lancer_action_cuisine()


func _on_cuisine_amenage() -> void:
	print("Cuisine aménagée.")
	var cout_total := 0
	for module in station.modules:
		print("- ", module.nom, " (Confort : ", module.confort, ", Coût : ", module.cout, ")")
		cout_total += module.cout

	print("Score de confort :", station.get_score_confort())
	print("Coût total :", cout_total)

	# Enchaîne avec l’infirmerie
	lancer_action_infirmerie()


func lancer_action_infirmerie() -> void:
	var action := Action.new()
	add_child(action)

	var questions : Array[String] = [
		"Quel type d'aménagement souhaitez-vous pour le confort des soins ?",
		"Quelle ambiance souhaitez-vous dans l'infirmerie ?"
	]

	var reponses : Array = []
	reponses.append([
		"Stockage médical organisé (Coût: 150, Confort: +6)",
		"Ajout de rideaux d’intimité (Coût: 100, Confort: +8)",
		"Lumière tamisée (Coût: 50, Confort: +5)"
	] as Array[String])

	reponses.append([
		"Beige doux (Confort: +4)",
		"Bleu pastel (Confort: +2)",
		"Gris froid (Confort: -3)"
	] as Array[String])

	action.init(station, "Infirmerie", questions, reponses, Callable(self, "_on_infirmerie_amenage"))


func _on_infirmerie_amenage() -> void:
	print("Infirmerie aménagée.")
	var cout_total := 0
	for module in station.modules:
		print("- ", module.nom, " (Confort : ", module.confort, ", Coût : ", module.cout, ")")
		cout_total += module.cout

	print("Score de confort :", station.get_score_confort())
	print("Coût total :", cout_total)

	# Enchaîne avec le laboratoire
	lancer_action_laboratoire()


func lancer_action_laboratoire() -> void:
	var action := Action.new()
	add_child(action)

	var questions : Array[String] = [
		"Quels aménagements pour améliorer l’environnement de recherche ?",
		"Quel éclairage ou matériaux privilégier ?"
	]

	var reponses : Array = []
	reponses.append([
		"Matériaux isolants au sol (Coût: 200, Confort: +4)",
		"Bureaux individuels (Coût: 300, Confort: +10)",
		"Éclairage LED froid (Coût: 80, Confort: +2)"
	] as Array[String])

	reponses.append([
		"Blanc éclatant (Confort: +1)",
		"Gris froid (Confort: -3)",
		"Jaune doux (Confort: +4)"
	] as Array[String])

	action.init(station, "Laboratoire", questions, reponses, Callable(self, "_on_laboratoire_amenage"))


func _on_laboratoire_amenage() -> void:
	print("Laboratoire aménagé.")
	var cout_total := 0
	for module in station.modules:
		print("- ", module.nom, " (Confort : ", module.confort, ", Coût : ", module.cout, ")")
		cout_total += module.cout

	print("Score de confort :", station.get_score_confort())
	print("Coût total :", cout_total)

	# Enchaîne avec la salle commune
	lancer_action_salle_commune()


func lancer_action_salle_commune() -> void:
	var action := Action.new()
	add_child(action)

	var questions : Array[String] = [
		"Quels éléments souhaitez-vous pour favoriser la détente ?",
		"Quel style ou ambiance pour cette pièce de vie ?"
	]

	var reponses : Array = []
	reponses.append([
		"Canapés confortables (Coût: 250, Confort: +12)",
		"Coin jeux et loisirs (Coût: 180, Confort: +10)",
		"Mur végétalisé (Coût: 100, Confort: +6)"
	] as Array[String])

	reponses.append([
		"Jaune vif (Confort: +8)",
		"Beige doux (Confort: +4)",
		"Gris froid (Confort: -3)"
	] as Array[String])

	action.init(station, "Salle commune", questions, reponses, Callable(self, "_on_salle_commune_amenage"))


func _on_salle_commune_amenage() -> void:
	print("Salle commune aménagée.")
	var cout_total := 0
	for module in station.modules:
		print("- ", module.nom, " (Confort : ", module.confort, ", Coût : ", module.cout, ")")
		cout_total += module.cout

	print("✅ Aménagement terminé !")
	print("Score total de confort :", station.get_score_confort())
	print("Coût total final :", cout_total)

	# Ici tu peux enchaîner avec un écran de bilan, un classement ou une option de rejouer



func _on_button_pressed() -> void:
	if !has_node("ConfirmExitDialog"):
		audioplayer.stop()
		audioplayer = get_node_or_null("AudioStreamPlayerEnd")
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

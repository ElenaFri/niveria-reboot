class_name Action
extends Node

# === STRUCTURE DE L'ACTION ===

# Liste des questions à poser
var questions : Array[String] = []

# Pour chaque question, une liste de réponses possibles
# (non typé car Godot ne supporte pas Array[Array[String]])
var reponses = []

# Réponses choisies par le joueur
var reponses_joueur : Array[String] = []

# Référence vers la station à modifier
var station : Station

# Fonction de callback finale (appelée à la fin de l’action)
var callback_final : Callable


# === INITIALISATION DE L'ACTION ===

func init(_station : Station, _questions : Array, _reponses : Array, _callback_final : Callable) -> void:
	station = _station
	questions = _questions
	reponses = _reponses
	callback_final = _callback_final


	poser_question(0)


# === POSE DES QUESTIONS (récursivement) ===

func poser_question(index : int) -> void:
	if index >= questions.size():
		analyser_reponses()
		return

	# ⚠️ Conversion explicite en Array[String] pour éviter les erreurs de typage
	var choix_possibles = reponses[index] as Array[String]

	await BulleGestion.ask_question(
		questions[index],
		choix_possibles,
		"_reception_reponse",
		self
	)


# === TRAITEMENT DES RÉPONSES DU JOUEUR ===

func _reception_reponse(choix : String) -> void:
	reponses_joueur.append(choix)
	poser_question(reponses_joueur.size())


# === ANALYSE DES CHOIX ET AJOUT DU MODULE APPROPRIÉ ===
func analyser_reponses() -> void:
	var module : Module

	# 1er logique simple de choix basé sur le choix principal
	if "Repos" in reponses_joueur:
		module = Module.new("Choix : Repos", 20, 0, 10, true)
	elif "Activité physique" in reponses_joueur:
		module = Module.new("Choix : Activité physique", 10, 0, 30, true)
	elif "Travail scientifique" in reponses_joueur:
		module = Module.new("Choix : Travail scientifique", 20, 100, 20, true)
	
	# 2ème logique simple de choix basé sur le choix secondaire
	if "Intimité" in reponses_joueur:
		module = Module.new("Choix secondaire : Intimité", 10, 0, 5, true)
	elif "Cohésion de groupe" in reponses_joueur:
		module = Module.new("Choix secondaire : Cohésion de groupe", 15, 0, 20, true)
	elif "Performance" in reponses_joueur:
		module = Module.new("Choix secondaire : Performance", 5, 300, 10, true)
	
	# 3ème logique de choix basé sur les modules de Dortoir
	if "Dortoir" in reponses_joueur:
		NeveriaReboot.app.lancer_action_dortoir()
	
	if "6 lits bien espacés (Coût: 300, Confort: +6)" in reponses_joueur:
		module = Module.new("Lits espacés", 6, 0, 300, false)
	elif "Ajouter des cloisons (Coût: 100, Confort: +10)" in reponses_joueur:
		module = Module.new("Cloisons", 10, 0, 100, false)
	elif "Rideaux thermiques (Coût: 150, Confort: +15)" in reponses_joueur:
		module = Module.new("Rideaux thermiques", 15, 0, 150, false)
	elif "Tableau + tapis (Coût: 130, Confort: +8)" in reponses_joueur:
		module = Module.new("Tableau + tapis", 8, 0, 130, false)
	
	if "Bleu pastel (Confort: +2)" in reponses_joueur:
		module = Module.new("Couleur : Bleu pastel", 2, 0, 0, false)
	elif "Beige doux (Confort: +4)" in reponses_joueur:
		module = Module.new("Couleur : Beige doux", 4, 0, 0, false)
	elif "Gris froid (Confort: -3)" in reponses_joueur:
		module = Module.new("Couleur : Gris froid", -3, 0, 0, false)
	elif "Jaune vif (Confort: +8)" in reponses_joueur:
		module = Module.new("Couleur : Jaune vif", 8, 0, 0, false)
		
	elif "Cuisine" in reponses_joueur:
		NeveriaReboot.app.lancer_action_cuisine()
	
	if "Installer des plans de travail inox (Coût: 200, Confort: +15)" in reponses_joueur:
		module = Module.new("Plan de travail inox", 15, 200, 5, false)
	elif "Ajouter une hotte + ventilation (Coût: 150, Confort: +12)" in reponses_joueur:
		module = Module.new("Hotte + ventilation", 12, 150, 20, false)
	elif "Mettre des tables espacées (Coût: 100, Confort: +10)" in reponses_joueur:
		module = Module.new("Tables espacés", 10, 100, 0, false)
	elif "Ajouter des plantes/posters food (Coût: 80, Confort: +6)" in reponses_joueur:
		module = Module.new("Plantes/Posters", 6, 80, 0, false)
	elif "Installer un sol carrelé facile à laver (Coût: 120, Confort: +10)" in reponses_joueur:
		module= Module.new("Sol carrelé", 10, 120, 0, false)
	elif "Ajouter une lumière chaude au plafond (Coût: 70, Confort: +5)" in reponses_joueur:
		module = Module.new("Lumière chaude", 5, 70, 5, false)
	
	if "Jaune doux (Confort: +4)" in reponses_joueur:
		module = Module.new("Couleur : Jaune doux", 4, 0, 0, false)
	
	if module != null:
		station.ajouter_module(module)
	else:
		print("Erreur, module non définie")

	if callback_final.is_valid():
		callback_final.call()

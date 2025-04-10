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
	reponses_joueur.clear()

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
	
	# Logique simple de choix basé sur mots-clés
	if "Sport" in reponses_joueur or "détente" in reponses_joueur:
		module = Module.new("Salle de sport", 20, 5, 0, false)
	elif "science" in reponses_joueur or "isolation" in reponses_joueur:
		module = Module.new("Laboratoire", 10, 8, 0, true)
	elif "intimité" in reponses_joueur or "repos" in reponses_joueur:
		module = Module.new("Chambre confortable", 25, 1, 0, true)
	elif "6 lits bien espacés (Coût: 300, Confort: +6)" in reponses_joueur:
		module = module.new("Lits espacés", 6, 300, 0, false)
	elif "Ajouter des cloisons (Coût: 100, Confort: +10)" in reponses_joueur:
		module = module.new("Cloisons", 10, 100, 0, false)
	elif "Rideaux thermiques (Coût: 150, Confort: +15)" in reponses_joueur:
		module = module.new("Rideaux thermiques", 15, 150, 0, false)
	elif "Tableau + tapis (Coût: 130, Confort: +8)" in reponses_joueur:
		module = module.new("Tableau + tapis", 8, 130, 0, false)
	elif "Bleu pastel (Confort: +2)" in reponses_joueur:
		module = module.new("Couleur : Bleu pastel", 2, 0, 0, false)
	elif "Beige doux (Confort: +4)" in reponses_joueur:
		module = module.new("Couleur : Beige doux", 4, 0, 0, false)
	elif "Gris froid (Confort: -3)" in reponses_joueur:
		module = module.new("Couleur : Gris froid", -3, 0, 0, false)
	elif "Jaune vif (Confort: +8)" in reponses_joueur:
		module = module.new("Couleur : Jaune vif", 8, 0, 0, false)
	else:
		module = Module.new("Module générique", 10, 2, 0, false)

	station.ajouter_module(module)

	# Appeler la suite du jeu si définie
	if callback_final.is_valid():
		callback_final.call()

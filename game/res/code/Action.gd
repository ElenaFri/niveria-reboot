class_name Action
extends Node

# === STRUCTURE DE L'ACTION ===

# Liste des questions à poser
var questions : Array[String] = []

# Pour chaque question, une liste de réponses possibles
var reponses = [] # Tableau de tableaux, mais non typé

# Réponses choisies par le joueur (mêmes index que questions)
var reponses_joueur : Array[String] = []

# Référence vers la station à modifier
var station : Station

# Fonction de callback finale
var callback_final : Callable


# === LANCEMENT DE L'ACTION ===
func init(_station : Station, _questions, _reponses, _callback_final : Callable) -> void:
	station = _station
	questions = _questions
	reponses = _reponses
	callback_final = _callback_final
	reponses_joueur.clear()

	poser_question(0)


# === POSE RÉCURSIVE DES QUESTIONS ===

func poser_question(index : int) -> void:
	if index >= questions.size():
		analyser_reponses()
		return

	await BulleGestion.ask_question(
		questions[index],
		reponses[index],
		"_reception_reponse",
		self
	)

	# La suite est gérée dans la méthode _reception_reponse


# === RÉCEPTION DES CHOIX UTILISATEUR ===

func _reception_reponse(choix : String) -> void:
	reponses_joueur.append(choix)
	poser_question(reponses_joueur.size())


# === ANALYSE FINALE ET AJOUT DU MODULE ===

func analyser_reponses() -> void:
	# Exemple : si les réponses contiennent certains mots clés, on déduit un module adapté

	var module : Module

	if "Sport" in reponses_joueur or "détente" in reponses_joueur:
		module = Module.new("Salle de sport", 20, 5, false)
	elif "science" in reponses_joueur or "isolation" in reponses_joueur:
		module = Module.new("Laboratoire", 10, 8, true)
	elif "intimité" in reponses_joueur or "repos" in reponses_joueur:
		module = Module.new("Chambre confortable", 25, 1, true)
	else:
		module = Module.new("Module générique", 10, 2, false)

	station.ajouter_module(module)

	# Appel de fin (peut être utilisé pour relancer une phase ou continuer le jeu)
	if callback_final.is_valid():
		callback_final.call()

class_name Action
extends Node

# === STRUCTURE DE L'ACTION ===

var questions : Array[String] = []
var reponses = [] # Tableau de Array[String]
var reponses_joueur : Array[String] = []

var station : Station
var callback_final : Callable
var nom_module : String


# === INITIALISATION ===

func init(_station: Station, _nom_module: String, _questions: Array, _reponses: Array, _callback_final: Callable) -> void:
	station = _station
	nom_module = _nom_module
	questions = _questions
	reponses = _reponses
	callback_final = _callback_final
	reponses_joueur.clear()

	poser_question(0)


# === AFFICHAGE DES QUESTIONS ===

func poser_question(index: int) -> void:
	if index >= questions.size():
		analyser_reponses()
		return

	var choix_possibles : Array[String] = []
	for element in reponses[index]:
		if typeof(element) == TYPE_STRING:
			choix_possibles.append(element)

	await BulleGestion.ask_question(
		questions[index],
		choix_possibles,
		"_reception_reponse",
		self
	)


# === TRAITEMENT DES RÉPONSES ===

func _reception_reponse(choix: String) -> void:
	reponses_joueur.append(choix)
	poser_question(reponses_joueur.size())


# === ANALYSE FINALE ET AJOUT DU MODULE ===

func analyser_reponses() -> void:
	var nom_base := nom_module
	var confort_total := 0
	var bruit := 0
	var cout_total := 0
	var vital := true

	match nom_module:
		"Dortoir":
			confort_total += 10
			cout_total += 500
			bruit += 2
		"Cuisine":
			confort_total += 8
			cout_total += 700
			bruit += 4
		"Infirmerie":
			confort_total += 12
			cout_total += 900
			bruit += 1
		"Laboratoire":
			confort_total += 6
			cout_total += 1200
			bruit += 5
		"Salle commune":
			confort_total += 15
			cout_total += 400
			bruit += 6
			vital = false
		_:
			print("⚠️ Type de module inconnu :", nom_module)
			vital = false

	for r in reponses_joueur:
		match r:
			# Dortoir
			"6 lits bien espacés (Coût: 300, Confort: +6)":
				confort_total += 6; cout_total += 300
			"Ajouter des cloisons (Coût: 100, Confort: +10)":
				confort_total += 10; cout_total += 100
			"Rideaux thermiques (Coût: 150, Confort: +15)":
				confort_total += 15; cout_total += 150
			"Tableau + tapis (Coût: 130, Confort: +8)":
				confort_total += 8; cout_total += 130

			# Cuisine
			"Installer des plans de travail inox (Coût: 200, Confort: +15)":
				confort_total += 15; cout_total += 200; bruit += 1
			"Ajouter une hotte + ventilation (Coût: 150, Confort: +12)":
				confort_total += 12; cout_total += 150; bruit += 2
			"Mettre des tables espacées (Coût: 100, Confort: +10)":
				confort_total += 10; cout_total += 100
			"Ajouter des plantes/posters food (Coût: 80, Confort: +6)":
				confort_total += 6; cout_total += 80; bruit -= 1
			"Installer un sol carrelé facile à laver (Coût: 120, Confort: +10)":
				confort_total += 10; cout_total += 120
			"Ajouter une lumière chaude au plafond (Coût: 70, Confort: +5)":
				confort_total += 5; cout_total += 70

			# Infirmerie
			"Stockage médical organisé (Coût: 150, Confort: +6)":
				confort_total += 6; cout_total += 150
			"Ajout de rideaux d’intimité (Coût: 100, Confort: +8)":
				confort_total += 8; cout_total += 100
			"Lumière tamisée (Coût: 50, Confort: +5)":
				confort_total += 5; cout_total += 50

			# Laboratoire
			"Matériaux isolants au sol (Coût: 200, Confort: +4)":
				confort_total += 4; cout_total += 200; bruit -= 2
			"Bureaux individuels (Coût: 300, Confort: +10)":
				confort_total += 10; cout_total += 300
			"Éclairage LED froid (Coût: 80, Confort: +2)":
				confort_total += 2; cout_total += 80

			# Salle commune
			"Canapés confortables (Coût: 250, Confort: +12)":
				confort_total += 12; cout_total += 250
			"Coin jeux et loisirs (Coût: 180, Confort: +10)":
				confort_total += 10; cout_total += 180
			"Mur végétalisé (Coût: 100, Confort: +6)":
				confort_total += 6; cout_total += 100; bruit -= 1

			# Couleurs & ambiance (valable pour plusieurs modules)
			"Bleu pastel (Confort: +2)":
				confort_total += 2
			"Beige doux (Confort: +4)":
				confort_total += 4
			"Gris froid (Confort: -3)":
				confort_total -= 3
			"Jaune vif (Confort: +8)":
				confort_total += 8
			"Jaune doux (Confort: +4)":
				confort_total += 4
			"Blanc éclatant (Confort: +1)":
				confort_total += 1

			_:
				pass

	var module = Module.new("Module : " + nom_base, confort_total, bruit, cout_total, vital)
	station.ajouter_module(module)

	print("✅ Module ajouté :", module.nom)
	print("   Confort:", module.confort, "| Coût:", module.cout, "| Bruit:", module.bruit)

	if callback_final.is_valid():
		callback_final.call()

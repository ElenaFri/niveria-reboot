class_name Action
extends Node

var questions : Array[String] = []
var reponses = []
var reponses_joueur :Array[String] = []

var station : Station
var callback_final : Callable
var nom_module : String

func init(_station: Station, _nom_module: String, _questions: Array, _reponses: Array, _callback_final: Callable) -> void:
	station = _station
	nom_module = _nom_module
	questions = _questions
	reponses = _reponses
	callback_final = _callback_final
	reponses_joueur.clear()

	poser_question(0)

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

func _reception_reponse(choix: String) -> void:
	reponses_joueur.append(choix)
	poser_question(reponses_joueur.size())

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
			"6 lits bien espacés (Coût: 300)":
				confort_total += 6; cout_total += 300
			"Ajouter des cloisons (Coût: 100)":
				confort_total += 10; cout_total += 100
			"Rideaux thermiques (Coût: 150)":
				confort_total += 15; cout_total += 150
			"Tableau + tapis (Coût: 130)":
				confort_total += 8; cout_total += 130

			# Cuisine
			"Plans de travail inox (Coût: 200)":
				confort_total += 15; cout_total += 200; bruit += 1
			"Hotte et ventilation (Coût: 150)":
				confort_total += 12; cout_total += 150; bruit += 2
			"Tables espacées (Coût: 100)":
				confort_total += 10; cout_total += 100
			"Plantes ou posters alimentaires (Coût: 80)":
				confort_total += 6; cout_total += 80; bruit -= 1
			"Sol carrelé facile à laver (Coût: 120)":
				confort_total += 10; cout_total += 120
			"Lumière chaude au plafond (Coût: 70)":
				confort_total += 5; cout_total += 70

			# Infirmerie
			"Stockage organisé (Coût: 150)":
				confort_total += 6; cout_total += 150
			"Rideaux d’intimité (Coût: 100)":
				confort_total += 8; cout_total += 100
			"Lumière tamisée (Coût: 50)":
				confort_total += 5; cout_total += 50

			# Laboratoire
			"Sol isolant (Coût: 200)":
				confort_total += 4; cout_total += 200; bruit -= 2
			"Bureaux individuels (Coût: 300)":
				confort_total += 10; cout_total += 300
			"Éclairage LED froid (Coût: 80)":
				confort_total += 2; cout_total += 80

			# Salle commune
			"Canapés confortables (Coût: 250)":
				confort_total += 12; cout_total += 250
			"Coin jeux et loisirs (Coût: 180)":
				confort_total += 10; cout_total += 180
			"Mur végétalisé (Coût: 100)":
				confort_total += 6; cout_total += 100; bruit -= 1

			# Ambiances générales (sans coût)
			"Bleu pastel":
				confort_total += 2
			"Beige doux":
				confort_total += 4
			"Gris froid":
				confort_total -= 3
			"Jaune vif":
				confort_total += 8
			"Jaune doux":
				confort_total += 4
			"Blanc éclatant":
				confort_total += 1

			_:
				print("Réponse non reconnue :", r)

	var module = Module.new("Module : " + nom_base, confort_total, bruit, cout_total, vital)
	station.ajouter_module(module)

	print("✅ Module ajouté :", module.nom)
	print("   Confort:", module.confort, "| Coût:", module.cout, "| Bruit:", module.bruit)

	if callback_final.is_valid():
		callback_final.call()

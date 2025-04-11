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
	var retour := "🧠 Analyse de vos choix :\n\n"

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
			# DORTOIR
			"6 lits bien espacés (Coût: 300)":
				confort_total += 6; cout_total += 300
				retour += "- L'espacement des lits limite les nuisances sonores et favorise un sommeil réparateur.\n"
			"Ajouter des cloisons (Coût: 100)":
				confort_total += 10; cout_total += 100
				retour += "- Les cloisons augmentent l’intimité et réduisent le stress lié à la promiscuité.\n"
			"Rideaux thermiques (Coût: 150)":
				confort_total += 15; cout_total += 150
				retour += "- Un choix intelligent pour l'isolation contre le froid glacial antarctique.\n"
			"Tableau + tapis (Coût: 130)":
				confort_total += 8; cout_total += 130
				retour += "- L’ajout de déco rend le lieu plus chaleureux et psychologiquement apaisant.\n"

			# CUISINE
			"Plans de travail inox (Coût: 200)":
				confort_total += 15; cout_total += 200; bruit += 1
				retour += "- L’inox est pratique mais peut être froid visuellement et bruyant à l’usage.\n"
			"Hotte et ventilation (Coût: 150)":
				confort_total += 12; cout_total += 150; bruit += 2
				retour += "- Bon choix technique, mais attention au bruit constant de ventilation.\n"
			"Tables espacées (Coût: 100)":
				confort_total += 10; cout_total += 100
				retour += "- Favorise les repas sans gêne et améliore les échanges sociaux.\n"
			"Plantes ou posters alimentaires (Coût: 80)":
				confort_total += 6; cout_total += 80; bruit -= 1
				retour += "- Ces éléments de nature et de couleur diminuent le stress et améliorent l’ambiance.\n"
			"Sol carrelé facile à laver (Coût: 120)":
				confort_total += 10; cout_total += 120
				retour += "- Le carrelage facilite l'hygiène, essentiel en milieu isolé.\n"
			"Lumière chaude au plafond (Coût: 70)":
				confort_total += 5; cout_total += 70
				retour += "- La lumière chaude est essentielle pour contrer la froideur ambiante.\n"

			# INFIRMERIE
			"Stockage organisé (Coût: 150)":
				confort_total += 6; cout_total += 150
				retour += "- Le rangement médical optimise les soins d'urgence et la sérénité des patients.\n"
			"Rideaux d’intimité (Coût: 100)":
				confort_total += 8; cout_total += 100
				retour += "- Indispensable pour préserver la dignité des patients.\n"
			"Lumière tamisée (Coût: 50)":
				confort_total += 5; cout_total += 50
				retour += "- La lumière douce réduit l’anxiété des blessés ou malades.\n"

			# LABORATOIRE
			"Sol isolant (Coût: 200)":
				confort_total += 4; cout_total += 200; bruit -= 2
				retour += "- Bon choix acoustique : moins de réverbération dans l’espace de travail.\n"
			"Bureaux individuels (Coût: 300)":
				confort_total += 10; cout_total += 300
				retour += "- Favorise la concentration et l’ergonomie dans les tâches scientifiques.\n"
			"Éclairage LED froid (Coût: 80)":
				confort_total += 2; cout_total += 80
				retour += "- Peu coûteux mais peut fatiguer les yeux à long terme.\n"

			# SALLE COMMUNE
			"Canapés confortables (Coût: 250)":
				confort_total += 12; cout_total += 250
				retour += "- Excellent pour les moments de repos collectif. Bonne récupération garantie.\n"
			"Coin jeux et loisirs (Coût: 180)":
				confort_total += 10; cout_total += 180
				retour += "- Important pour briser la monotonie et renforcer les liens d’équipe.\n"
			"Mur végétalisé (Coût: 100)":
				confort_total += 6; cout_total += 100; bruit -= 1
				retour += "- La nature apaise l’esprit et rompt avec la stérilité des stations polaires.\n"

			# AMBIANCE COULEURS
			"Bleu pastel":
				confort_total += 2
				retour += "- Le bleu apaise mais peut paraître froid dans un environnement déjà glacial.\n"
			"Beige doux":
				confort_total += 4
				retour += "- Teinte neutre et rassurante, idéale pour éviter l’ennui visuel.\n"
			"Gris froid":
				confort_total -= 3
				retour += "- À éviter : le gris froid accentue la solitude et la dépression.\n"
			"Jaune vif":
				confort_total += 8
				retour += "- Bonne énergie : ce jaune stimule l’humeur dans un contexte difficile.\n"
			"Jaune doux":
				confort_total += 4
				retour += "- Lumineux mais calme : un choix équilibré.\n"
			"Blanc éclatant":
				confort_total += 1
				retour += "- Attention à l’effet clinique. Peut rappeler un hôpital stérile.\n"

			_:
				retour += "- Choix inconnu : «%s».\n" % r

	# Création du module
	var module = Module.new("Module : " + nom_base, confort_total, cout_total, bruit, vital)
	station.ajouter_module(module)
	if not(NeveriaReboot.app._budget.payer(cout_total)):
		return

	print("✅ Module ajouté :", module.nom)
	print("   Confort:", module.confort, "| Coût:", module.cout, "| Bruit:", module.bruit)

	# 🧾 Afficher feedback personnalisé
	await BulleGestion.send_message(retour, true)

	if callback_final.is_valid():
		callback_final.call()

class_name NeveriaReboot
extends Node

static var app : NeveriaReboot

var station : Station
var audioplayer : AudioStreamPlayer
var _budget : Budget

func _ready() -> void:
	app = self
	_budget = Budget.new()
	add_child(_budget)

	_budget.definir_budget_initial(5000)
	var intro := Introduction.new()
	intro.start_intro()

	audioplayer = get_node("AudioStreamPlayerStart")
	audioplayer.play()

func game_start() -> void:
	station = Station.new()
	add_child(station)
	station.reset_station()
	station.set_structure("Architecture modulaire")

	lancer_action_dortoir()

# === MODULE : DORTOIR ===
func lancer_action_dortoir() -> void:
	await annoncer_module("Dortoir", 500)
	var action := Action.new()
	add_child(action)

	var questions : Array[String] = [
		"Quel aménagement pour le confort du dortoir ?",
		"Quel choix de décoration ou ambiance visuelle ?"
	]

	var reponses = []
	reponses.append([
		"6 lits bien espacés (Coût: 300)",
		"Ajouter des cloisons (Coût: 100)",
		"Rideaux thermiques (Coût: 150)",
		"Tableau + tapis (Coût: 130)"
	])
	reponses.append([
		"Bleu pastel",
		"Beige doux",
		"Gris froid",
		"Jaune vif"
	])

	action.init(station, "Dortoir", questions, reponses, Callable(self, "_on_dortoir_amenage"))

func _on_dortoir_amenage() -> void:
	lancer_action_cuisine()

# === MODULE : CUISINE ===
func lancer_action_cuisine() -> void:
	await annoncer_module("Cuisine", 700)

	var action := Action.new()
	add_child(action)

	var questions  : Array[String] = [
		"Quel équipement souhaitez-vous ajouter à la cuisine ?",
		"Autre amélioration possible ?",
		"Quelle ambiance lumineuse ou ton général ?"
	]

	var reponses = []
	reponses.append([
		"Plans de travail inox (Coût: 200)",
		"Hotte et ventilation (Coût: 150)",
		"Tables espacées (Coût: 100)"
	]as Array[String])
	reponses.append([
		"Plantes ou posters alimentaires (Coût: 80)",
		"Sol carrelé facile à laver (Coût: 120)",
		"Lumière chaude au plafond (Coût: 70)"
	]as Array[String])
	reponses.append([
		"Jaune doux",
		"Gris froid",
		"Blanc éclatant"
	]as Array[String])

	action.init(station, "Cuisine", questions, reponses, Callable(self, "_on_cuisine_amenage"))

func _on_cuisine_amenage() -> void:
	lancer_action_infirmerie()

# === MODULE : INFIRMERIE ===
func lancer_action_infirmerie() -> void:
	await annoncer_module("Infirmerie", 900)

	var action := Action.new()
	add_child(action)

	var questions  : Array[String] = [
		"Quel type d'aménagement souhaitez-vous pour l'infirmerie ?",
		"Quelle ambiance souhaitez-vous y instaurer ?"
	]

	var reponses = []
	reponses.append([
		"Stockage organisé (Coût: 150)",
		"Rideaux d’intimité (Coût: 100)",
		"Lumière tamisée (Coût: 50)"
	]as Array[String])
	reponses.append([
		"Beige doux",
		"Bleu pastel",
		"Gris froid"
	]as Array[String])

	action.init(station, "Infirmerie", questions, reponses, Callable(self, "_on_infirmerie_amenage"))

func _on_infirmerie_amenage() -> void:
	lancer_action_laboratoire()

# === MODULE : LABORATOIRE ===
func lancer_action_laboratoire() -> void:
	await annoncer_module("Laboratoire", 1200)

	var action := Action.new()
	add_child(action)

	var questions : Array[String] = [
		"Quel aménagement pour améliorer l’environnement de recherche ?",
		"Quel éclairage ou matériaux privilégier ?"
	]

	var reponses = []
	reponses.append([
		"Sol isolant (Coût: 200)",
		"Bureaux individuels (Coût: 300)",
		"Éclairage LED froid (Coût: 80)"
	]as Array[String])
	reponses.append([
		"Blanc éclatant",
		"Gris froid",
		"Jaune doux"
	]as Array[String])

	action.init(station, "Laboratoire", questions, reponses, Callable(self, "_on_laboratoire_amenage"))

func _on_laboratoire_amenage() -> void:
	lancer_action_salle_commune()

# === MODULE : SALLE COMMUNE ===
func lancer_action_salle_commune() -> void:
	await annoncer_module("Salle commune", 400)

	var action := Action.new()
	add_child(action)

	var questions : Array[String] = [
		"Quels éléments souhaitez-vous pour favoriser la détente ?",
		"Quel style ou ambiance pour cette pièce de vie ?"
	]

	var reponses = []
	reponses.append([
		"Canapés confortables (Coût: 250)",
		"Coin jeux et loisirs (Coût: 180)",
		"Mur végétalisé (Coût: 100)"
	]as Array[String])
	reponses.append([
		"Jaune vif",
		"Beige doux",
		"Gris froid"
	]as Array[String])

	action.init(station, "Salle commune", questions, reponses, Callable(self, "_on_salle_commune_amenage"))

func _on_salle_commune_amenage() -> void:
	var cout_total := 0
	var confort := station.get_score_confort()
	var bruit := station.get_bruit_total()
	for module in station.modules:
		cout_total += module.cout

	print("\n✅ Tous les modules ont été aménagés.")
	for module in station.modules:
		print("- ", module.nom, " (Confort : ", module.confort, ", Coût : ", module.cout, ")")

	print("🏁 Score final de confort :", confort)
	print("💰 Coût total final :", cout_total)
	print("🔊 Bruit total :", bruit)

	# Affiche un message final personnalisé
	afficher_bilan_final(confort, cout_total, bruit)

func afficher_bilan_final(confort: int, cout_total: int, bruit: int) -> void:
	var message1 := "📊 Bilan final de votre station scientifique :\n\n"
	message1 += "Confort total : %d\n" % confort
	message1 += "Coût total : %d crédits\n" % cout_total
	message1 += "Niveau sonore global : %d\n" % bruit

	await BulleGestion.send_message(message1, true)

	var message2 := ""

	# Analyse du confort
	if confort >= 80:
		message2 += "✨ Vos choix architecturaux offrent un cadre de vie exceptionnel. L'équipe scientifique vous remerciera pendant des générations !\n"
	elif confort >= 60:
		message2 += "😊 Le confort est globalement bon, quelques améliorations seraient possibles, mais la base est agréable à vivre.\n"
	elif confort >= 40:
		message2 += "😐 Le confort est moyen. L'équipe risque de subir la rudesse du climat au quotidien.\n"
	else:
		message2 += "❄️ Le confort est insuffisant. L'équipe vivra dans des conditions précaires... Espérons qu'ils survivent à l’hiver antarctique.\n"

	# Analyse du coût
	if cout_total <= 4000:
		message2 += "\n💡 Vous avez su construire une base fonctionnelle avec un budget très maîtrisé. Bravo !"
	elif cout_total <= 4500:
		message2 += "\n💸 Budget bien géré. Certaines concessions ont été faites mais le résultat est solide."
	else:
		message2 += "\n Le coût est élevé mais votre station est luxueuse."

	# Analyse du bruit
	if bruit >= 10:
		message2 += "\n\n🔊 Le niveau sonore est élevé. Cela risque de perturber le sommeil et la concentration."
	elif bruit <= 0:
		message2 += "\n\n🔇 La station est bien isolée du bruit. Un cadre propice au repos et à la productivité."

	await BulleGestion.send_message(message2, true)





# === QUITTER ===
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


func annoncer_module(nom: String, cout: int) -> void:
	await BulleGestion.send_message(
		"🛠️ Prochaine étape : aménagement du module **%s**.\n💰 Coût principal estimé : %d crédits." % [nom, cout],
		true
	)

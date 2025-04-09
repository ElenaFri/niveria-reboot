class_name BulleGestion
extends Node


static var liste_notif_count : Array = []



static func ask_question(question : String, reponse : Array[String] ,fonction : String, node : Node) -> void:
	var objet = question.substr(0,15)+".."

	var scene = load("res://res/code/Bulle/BulleQuestion/PanelBulleQuestion.tscn")
	var bulle = scene.instantiate()
	NeveriaReboot.app.add_child(bulle)
	if bulle.has_method("init"):
		bulle.init(question, reponse, fonction, node)
	await bulle.tree_exited


static func send_message(message : String, notif : bool) -> void:

	#stocker le message dans la file d'attente
	var count
	if liste_notif_count.size() > 0:
		count = liste_notif_count[liste_notif_count.size()-1]+1
	else:
		count = 1
	liste_notif_count.append(count)
	
	# tant que la file est prise on attend
	while liste_notif_count[0] != count:
		await NeveriaReboot.app.get_tree().create_timer(0.5).timeout
	
	# quand la file est libre on affiche le message
	var scene = load("res://res/code/Bulle/BulleMessage/PanelBulleMessage.tscn")
	var bulle = scene.instantiate()
	NeveriaReboot.app.add_child(bulle)
	if bulle.has_method("init"):
		bulle.init(message)
	await bulle.tree_exited
	liste_notif_count.erase(count)

extends Node

func _ready() -> void:
	start_intro()

func start_intro() -> void:
	await BulleGestion.send_message("L'ancienne station polaire Concordia vient d'être entièrement détruite par un missile.", true)
	await BulleGestion.send_message("Un scandale international a éclaté : conditions de vie inhumaines, conflit franco-italien, défauts structurels...", true)
	await BulleGestion.send_message("Vous avez été nommé architecte en chef pour concevoir une toute nouvelle station en Antarctique.", true)
	await BulleGestion.send_message("Votre objectif ? Maximiser le confort des scientifiques, malgré un budget restreint et des conditions extrêmes.", true)
	await BulleGestion.ask_question(
		"Êtes-vous prêt à relever le défi et réinventer l’architecture polaire ?",
		["Oui, donnons-leur un vrai chez-soi !", "Non, je préfère la chaleur des tropiques..."],
		"lancer_jeu",
		self
	)

func lancer_jeu(index_reponse: int) -> void:
	if index_reponse == 0:
		BulleGestion.send_message("Parfait ! Préparez vos plans : la conception commence maintenant...", true)
		# Charger la scène principale de gameplay
		get_tree().change_scene_to_file("res://res/scenes/MainGame.tscn")
	else:
		BulleGestion.send_message("Vous avez décliné la mission. Dommage, les chercheurs resteront frigorifiés.", true)
		# Optionnel : retour menu ou quitter
		get_tree().quit()

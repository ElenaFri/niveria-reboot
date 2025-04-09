class_name Module
extends Resource

# Type de module (ex: chambre, labo, salle commune...)
var nom : String
var confort : int = 0     # influence le score global de confort
var bruit : int = 0       # gêne potentielle pour les zones voisines
var vital : bool = false  # est-ce un module vital ? (ex: infirmerie, cuisine)

func _init(nom : String = "", confort : int = 0, bruit : int = 0, vital : bool = false) -> void:
	self.nom = nom
	self.confort = confort
	self.bruit = bruit
	self.vital = vital

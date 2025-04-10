class_name Module
extends Resource

# === ATTRIBUTS D'UN MODULE ===

# Nom du module (ex : "Chambre", "Labo de glaciologie", "Salle de repos")
var nom : String

# Score de confort que ce module apporte à la station (positif ou nul)
var confort : int = 0

# Score de budget que ce module apporte à la station (positif ou négatif)
var cout : int = 0

# Niveau de bruit généré (impacte potentiellement les zones voisines)
var bruit : int = 0

# Est-ce un module vital ? (obligatoire pour le bon fonctionnement de la station)
var vital : bool = false


# === CONSTRUCTEUR DU MODULE ===

# On peut créer un module directement avec ses paramètres
func _init(nom : String = "", confort : int = 0, cout : int = 0, bruit : int = 0, vital : bool = false) -> void:
	self.nom = nom
	self.confort = confort
	self.cout = cout
	self.bruit = bruit
	self.vital = vital

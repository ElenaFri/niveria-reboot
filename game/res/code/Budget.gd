class_name Budget
extends Node

var budget_total : int = 10000
var budget_restant : int = budget_total

signal budget_mis_a_jour(nouveau_budget : int)

func _ready() -> void:
	print("Budget initialisé :", budget_total)

func peut_payer(montant : int) -> bool:
	return montant <= budget_restant

func payer(montant : int) -> bool:
	if peut_payer(montant):
		budget_restant -= montant
		emit_signal("budget_mis_a_jour", budget_restant)
		return true
	else:
		print("Fonds insuffisants : ", budget_restant, " / requis : ", montant)
		return false

func rembourser(montant : int) -> void:
	budget_restant += montant
	emit_signal("budget_mis_a_jour", budget_restant)

func reset_budget() -> void:
	budget_restant = budget_total
	emit_signal("budget_mis_a_jour", budget_restant)

func definir_budget_initial(valeur : int) -> void:
	budget_total = valeur
	reset_budget()

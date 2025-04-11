class_name Budget
extends Node

var budget_total : int = 0
var budget_restant : int = budget_total

signal budget_mis_a_jour(nouveau_budget : int)

func _ready() -> void:
	print("Budget initialisé :", budget_total)


func peut_payer(montant : int) -> bool:
	return montant <= budget_restant

func payer(montant : int) -> bool:
	if peut_payer(montant):
		budget_restant -= montant
		var cout : Label = NeveriaReboot.app.get_node("budget")
		cout.text = str(budget_restant)
		emit_signal("budget_mis_a_jour", budget_restant)
		return true
	else:
		print("Fonds insuffisants : ", budget_restant, " / requis : ", montant)
		BulleGestion.send_message("Fonds insuffisants, vous avez échoué à votre mission", false)
		return false

func reset_budget() -> void:
	budget_restant = budget_total
	emit_signal("budget_mis_a_jour", budget_restant)

func definir_budget_initial(valeur : int) -> void:
	budget_total = valeur
	var cout : Label = NeveriaReboot.app.get_node("budget")
	cout.text = str(budget_total)
	reset_budget()

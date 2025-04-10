extends Node2D

var _question : String
var _fonctionReponse : String
var _reponse : Array[String]

var _node : Node

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func init(question: String, reponse: Array[String], fonction: String, node: Node) -> void:
	_fonctionReponse = fonction
	_node = node
	_reponse = reponse
	_question = question
	
	# Configuration du panel parent
	var panel = get_node("PanelReponse")
	panel.size_flags_vertical = Control.SIZE_EXPAND_FILL
	panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	
	# Container avec scroll si nécessaire
	var scroll_container = ScrollContainer.new()
	scroll_container.size_flags_vertical = Control.SIZE_EXPAND_FILL
	panel.add_child(scroll_container)
	
	var container = VBoxContainer.new()
	container.size_flags_vertical = Control.SIZE_EXPAND_FILL
	container.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll_container.add_child(container)
	get_node("Question").text = question
	
	for i in reponse.size():
		create_question_button(i, container)

func create_question_button(id: int, container: VBoxContainer) -> void:
	var button = Button.new()
	button.text = _reponse[id]
	
	# Configuration responsive
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button.custom_minimum_size.y = 80  # Hauteur minimale
	
	# Style adaptable
	var style = StyleBoxFlat.new()
	style.bg_color = Color(0.2, 0.2, 0.3)
	style.corner_radius = 8
	style.set_content_margin_all(20)  # Marge interne
	button.add_theme_stylebox_override("normal", style)
	
	# Police scalable
	button.add_theme_font_size_override("font_size", 40)
	button.clip_text = false
	
	button.set_meta("_scale", 2.0)  # Béquille, force le scaling
	container.add_child(button)
	button.pressed.connect(_on_answer_pressed.bind(id))


func _on_answer_pressed(id : int) -> void:
	var c : Callable = Callable(_node, _fonctionReponse)
	c.call(_reponse[id])
	queue_free()

func _notification(what):
	if what == Control.NOTIFICATION_RESIZED:
		update_button_sizes()

func update_button_sizes():
	var panel_size = get_node("PanelReponse").size
	var font_size = clamp(panel_size.x * 0.04, 16, 32)  # Taille dynamique

	for button in get_tree().get_nodes_in_group("response_buttons"):
		button.add_theme_font_size_override("font_size", font_size)

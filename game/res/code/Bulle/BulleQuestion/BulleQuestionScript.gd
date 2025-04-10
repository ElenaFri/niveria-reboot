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
	
	var panel = get_node("PanelReponse")
	panel.custom_minimum_size = Vector2(600, 800)
	panel.size_flags_vertical = Control.SIZE_EXPAND_FILL
	
	get_node("Question").text = _question

	var container = VBoxContainer.new()
	container.size_flags_vertical = Control.SIZE_EXPAND_FILL
	container.add_theme_constant_override("separation", 100)
	panel.add_child(container)
	
	for i in reponse.size():
		create_question_button(i, container)

func create_question_button(id: int, container: VBoxContainer) -> void:
	var button = Button.new()
	button.text = _reponse[id]

	button.custom_minimum_size = Vector2(400, 150)
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL

	var style = StyleBoxFlat.new()
	style.bg_color = Color(0.2, 0.2, 0.3)
	style.corner_radius = 8
	button.add_theme_stylebox_override("normal", style)
	button.add_theme_font_size_override("font_size", 30)
	
	container.add_child(button)
	button.pressed.connect(_on_answer_pressed.bind(id))


func _on_answer_pressed(id : int) -> void:
	var c : Callable = Callable(_node, _fonctionReponse)
	c.call(_reponse[id])
	queue_free()

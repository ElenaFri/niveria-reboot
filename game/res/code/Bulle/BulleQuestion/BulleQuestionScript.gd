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
	
	get_node("Question").text = question
	var container = VBoxContainer.new()
	get_node("PanelReponse").add_child(container)
	
	for i in reponse.size():
		var button = Button.new()
		button.text = reponse[i]
		button.add_theme_font_size_override("font_size", 30)
		container.add_child(button)
		button.pressed.connect(_on_answer_pressed.bind(i))

func create_question_button(id: int, container: VBoxContainer) -> void:
	var button = Button.new()
	button.text = _reponse[id]
	button.add_theme_font_size_override("font_size", 30)
	
	var style = StyleBoxFlat.new()
	style.bg_color = Color(0.2, 0.2, 0.3)
	button.add_theme_stylebox_override("normal", style)
	
	container.add_child(button)
	button.pressed.connect(_on_answer_pressed.bind(id))


func _on_answer_pressed(id : int) -> void:
	var c : Callable = Callable(_node, _fonctionReponse)
	c.call(_reponse[id])
	queue_free()

extends Control

class RoundContainer:
	var won: bool = false
	
	var panel: PanelContainer
	var round_label: Label
	var score_label: Label
	
	func _init(_panel: PanelContainer, _round: Label, _score: Label) -> void:
		panel = _panel
		round_label = _round
		score_label = _score

var round_n: RoundContainer
var round_n1: RoundContainer
var round_n2: RoundContainer
var round_list: Array[RoundContainer] = [round_n, round_n1, round_n2]
var current_round: RoundContainer

var round_panel1: PanelContainer
var round_panel2: PanelContainer
var round_panel3: PanelContainer
var round_panel_list: Array[PanelContainer] = [round_panel1, round_panel2, round_panel3]

var round_label1: Label
var round_label2: Label
var round_label3: Label
var round_label_list: Array[Label] = [round_label1, round_label2, round_label3]

var score_value1: Label
var score_value2: Label
var score_value3: Label
var score_value_list: Array[Label] = [score_value1, score_value2, score_value3]

func _ready() -> void:
	var round_label_nodes: Array[Label] = [%RoundLabel1, %RoundLabel2, %RoundLabel3]
	var score_value_nodes: Array[Label] = [%ScoreValue1, %ScoreValue2, %ScoreValue3]
	var round_panel_nodes: Array[PanelContainer] = [%PanelContainer1, %PanelContainer2, %PanelContainer3]
	
	var index: int = 0
	for node in round_label_nodes:
		round_label_list[index] = node
		index += 1
	
	index = 0
	for node in score_value_nodes:
		score_value_list[index] = node
		index += 1
	
	index = 0
	for node in round_panel_nodes:
		round_panel_list[index] = node
		index += 1
	
	# Set 3 round container classes
	for i in range(len(round_list)):
		var panel: PanelContainer = round_panel_list[i]
		var round_label: Label = round_label_list[i]
		var score_label: Label = score_value_list[i]
		round_list[i] = RoundContainer.new(panel, round_label, score_label)
	
	# Called once before the first round starts (internal round counter is 0)
	set_menu(GameData.round_number + 1)


func set_menu(value: int) -> void:
	var offset: int = 0
	for _round in round_list:
		var stylebox: StyleBox = _round.panel.get_theme_stylebox("panel")
		_round.round_label.text = "ROUND " + str(value + offset)
		_round.score_label.text = str(GameData.ROUND_SCORE_SCALING[(value - 1) + offset])
		stylebox.border_color = Color.GRAY
		stylebox.bg_color = Color(0.318, 0.318, 0.318)
		offset += 1

func update_menu(value: int) -> void:
	if !GameData.round_won:
		var stylebox: StyleBox = current_round.panel.get_theme_stylebox("panel")
		stylebox.border_color = Color.YELLOW
	else:
		var stylebox: StyleBox = current_round.panel.get_theme_stylebox("panel")
		stylebox.border_color = Color.DARK_RED
		stylebox.bg_color = Color.WEB_MAROON

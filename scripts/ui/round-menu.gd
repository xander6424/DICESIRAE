extends Control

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
	
	# Called once before the first round starts (internal round counter is 0)
	set_menu(GameData.round_number + 1)

func set_menu(round: int) -> void:
	var offset: int = 0
	for label in round_label_list:
		label.text = "ROUND " + str(round + offset)
		offset += 1
	
	offset = 0
	for label in score_value_list:
		label.text = str(GameData.ROUND_SCORE_SCALING[(round - 1) + offset])
		offset += 1

func update_menu(round: int) -> void:
	for panel in round_panel_list:
		var stylebox: StyleBox = panel.get_theme_stylebox("panel")
		
		if stylebox.border_color != Color.YELLOW:
			stylebox.border_color = Color.YELLOW
			break

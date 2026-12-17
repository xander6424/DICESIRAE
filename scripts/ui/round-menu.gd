extends Control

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
	
	var label_index: int = 0
	for node in round_label_nodes:
		round_label_list[label_index] = node
		label_index += 1
	
	label_index = 0
	for node in score_value_nodes:
		score_value_list[label_index] = node
		label_index += 1
	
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

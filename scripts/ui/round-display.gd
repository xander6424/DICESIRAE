extends Sprite2D

@onready var round_menu: Control = %RoundMenu

@onready var round_label1: Label = %RoundLabel1
@onready var round_label2: Label = %RoundLabel2
@onready var round_label3: Label = %RoundLabel3

var internal_counter: int = 0


func reset() -> void:
	round_menu.set_menu()

func new_round() -> void:
	if internal_counter > 2:
		internal_counter = 0
		round_menu.set_menu(GameData.round_number)
		
	self.texture = DiceData.ROUND_TEXTURES[internal_counter]
	internal_counter += 1
		
	# this can also determine which boss is selected when its a round of 3?

func _round_button_pressed() -> void:
	if !round_menu.visible:
		round_menu.visible = true
	else:
		round_menu.visible = false

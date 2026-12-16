extends Sprite2D

@onready var round_menu: Control = %RoundMenu
var internal_counter = 0

func new_round() -> void:
	if internal_counter > 2:
		internal_counter = 0
		
	self.texture = DiceData.ROUND_TEXTURES[internal_counter]
	internal_counter += 1
		
	# this can also determine which boss is selected when its a round of 3?

func _round_button_pressed() -> void:
	if !round_menu.visible:
		round_menu.visible = true
	else:
		round_menu.visible = false

extends Sprite2D

@onready var round_menu: Control = %RoundMenu

var internal_counter: int = 0


func intermission_set_early() -> void:
	round_menu.set_menu(GameData.round_number + 1)

func new_round() -> void:
	if internal_counter > 2:
		internal_counter = 0
		round_menu.set_menu(GameData.round_number)
		GameData.round_reward = 1
	
	round_menu.current_round = round_menu.round_list[internal_counter]
	self.texture = round_menu.current_round.round_texture
	internal_counter += 1
	GameData.round_reward += 1
	
	# this can also determine which boss is selected when its a round of 3?

func update_round() -> void:
	round_menu.update_menu(internal_counter)

func start_boss() -> void:
	var boss_round: Texture2D = await round_menu.select_boss()
	self.texture = boss_round

func _round_button_pressed() -> void:
	if !round_menu.visible:
		round_menu.visible = true
	else:
		round_menu.visible = false

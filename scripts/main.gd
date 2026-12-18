extends Node2D

signal _update_labels()
signal _reset_scorecard()
signal _update_scorecard()
signal _update_intermission()

@onready var background: ColorRect = %Background
@onready var title: RichTextLabel = %Title
@onready var round_display: Sprite2D = %RoundDisplay
@onready var roll_button: TextureButton = %RollButton
@onready var score_button: TextureButton = %ScoreButton
@onready var intermission: Control = %Intermission
@onready var shop: Control = %Shop
@onready var game_over: Control = %GameOver

var shop_instance: Control

var god_mode: bool = false # REMOVE this later


func _ready() -> void:
	GameData._reset_round.connect(_on_reset_round)
	DiceManager._update_round_status.connect(_on_update_round_status)
	reset_game()
	_on_reset_round()

# Signal (not yet?) to fully reset the whole game
func reset_game() -> void:
	print("STARTING NEW GAME...")
	roll_button.disabled = true
	score_button.disabled = true
	background.color = Color(0.22, 0.22, 0.22)
	DiceManager.create_starting_dice()

# Reset all labels, dice, and categories
func _on_reset_round() -> void:
	if shop.visible:
		background.color = Color(0.22, 0.22, 0.22)
		shop.visible = false
	
	GameData.round_number += 1
	print("ROUND ", GameData.round_number, "\n")
	
	
	# Activate pieces at beginning of round (temporary location)
	GameData.bonus_lots = 0
	GameData.bonus_rerolls = 0
	PieceManager.round_started()
	
	GameData.lots = GameData.STARTING_LOTS + GameData.bonus_lots
	GameData.rerolls = GameData.STARTING_REROLLS + GameData.bonus_rerolls
	GameData.grand_total = 0
	GameData.score_to_beat = GameData.ROUND_SCORE_SCALING[GameData.round_number - 1]
	GameData.round_won = false
	
	_reset_scorecard.emit()
	
	# Move all dice to draw pile and shuffle
	await DiceManager.round_started()
	DiceManager.toggle_all_dice(DiceManager.DISABLE)
	
	round_display.new_round()
	round_display.update_round()
	if GameData.round_number % 3 == 0: 
		if !GameData.boss_selected:
			await round_display.start_boss()
		
		# activate beginning of round boss ability
	
	roll_button.disabled = false
	score_button.disabled = false
	
	_update_labels.emit()


# Checks the status of the current round after events happen
func _on_update_round_status() -> void:
	print("UPDATING ROUND STATUS\n")
	
	if GameData.rerolls <= 0:
		roll_button.disabled = true
	
	# Checks if a category has been scored
	if GameData.current_lot_scored:
		print("LOT SCORED")
		
		GameData.lots -= 1
		GameData.rerolls = GameData.STARTING_REROLLS + GameData.bonus_rerolls
		GameData.first_lot_roll = true
		GameData.current_lot_scored = false
		DiceManager.all_dice_list.clear()
		
		# Check if the game has been automatically lost
		if GameData.lots <= 0 and GameData.grand_total < GameData.score_to_beat and !god_mode:
			roll_button.disabled = true
			_change_scene_status(GameData.round_won)
		else:
			# Checks and manages win condition
			if GameData.grand_total >= GameData.score_to_beat or god_mode:
				GameData.round_won = true
				roll_button.disabled = true
				score_button.disabled = true
				
				round_display.update_round()
				
				# Discard all remaining dice
				await DiceManager.discard_dice()
				await DiceManager.round_ended()
				
				_change_scene_status(GameData.round_won)
			else:
				await DiceManager.discard_dice()
				await DiceManager.draw_dice()
				DiceManager.toggle_all_dice(DiceManager.DISABLE)
				score_button.disabled = false
				roll_button.disabled = false
	
	_update_labels.emit()
	_update_scorecard.emit()
	if shop.visible:
		_reset_scorecard.emit()


func _change_scene_status(round_won: bool) -> void:
	if round_won:
		print("WIN!!!\n")
		_update_intermission.emit()
		intermission.visible = true
	else:
		print("LOSE.\n")
		title.text = "[wave amp=30 freq=0]DICESIRAE[/wave]" # Freeze title wave in place
		game_over.visible = true
		# Add a method to restart the game (call reset game in game over script)


func _on_roll_button_pressed() -> void:
	DiceManager.toggle_all_dice(DiceManager.DISABLE)


# GOD MODE (Shift + G) - FOR DEBUGGING
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("God Mode"):
		GameData.current_lot_scored = true
		god_mode = true
		GameData.money = 999
		
		await _on_update_round_status()
		
		god_mode = false

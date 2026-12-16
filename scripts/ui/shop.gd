extends Control

#signal _buy_piece()
signal _on_update_round_status()
signal _on_piece_purchased(piece)

@onready var piece_button: Button = %PieceButton
@onready var upgrade_category_button: Button = %UpgradeCategoryButton
@onready var modify_dice_button: Button = %ModifyDiceButton
@onready var skip_button: Button = %SkipButton
@onready var face_display: Control = %FaceDisplay

var current_dice: DiceInfo = null
var current_display: DiceDisplay = null


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	piece_button.pressed.connect(piece_button_pressed)
	upgrade_category_button.pressed.connect(upgrade_button_pressed)
	modify_dice_button.pressed.connect(dice_button_pressed)
	skip_button.pressed.connect(_shop_skip_button_pressed)
	DiceManager._alert_shop.connect(_on_dice_selected)

# Random piece button
func piece_button_pressed() -> void:
	if GameData.money >= 3 and PieceManager.active_piece_list.size() < PieceData.max_piece_hand_size:
		# Prevent infinite loop (for now)
		if PieceManager.active_piece_list.size() != PieceData.FULL_PIECE_LIST.size():
			# Pick a random piece not in use
			var random_piece: PieceInfo = PieceData.FULL_PIECE_LIST.pick_random()
			while random_piece.using:
				random_piece = PieceData.FULL_PIECE_LIST.pick_random()
			
			var piece_instance: PieceInfo = random_piece.duplicate()
			random_piece.using = true
			piece_instance.using = true
			
			PieceManager.active_piece_list.append(random_piece)
			_on_piece_purchased.emit(random_piece)
			print("PURCHASED: ", random_piece.piece_name)
			
			GameData.money -= 3
			
			_on_update_round_status.emit()
		else:
			print("MAXIMUM PIECES MET")
	else:
		print("UNABLE TO PURCHASE PIECE")


# Upgrade category button
func upgrade_button_pressed() -> void:
	if GameData.money >= 4:
		var category_selected: bool = false
		var current_category: CategoryInfo
		
		# Find which category was selected
		for category in CategoryData.active_category_info_list:
			if category.button.button_pressed:
				current_category = category
				category_selected = true
				break
		
		# Upgrade chosen category level
		if category_selected:
			match current_category.id:
				CategoryData.Category.ACES:
					current_category.base_add_score += 25
					current_category.base_mult_score += 2
				CategoryData.Category.TWOS:
					current_category.base_add_score += 25
					current_category.base_mult_score += 2
				CategoryData.Category.THREES:
					current_category.base_add_score += 25
					current_category.base_mult_score += 2
				CategoryData.Category.TWO_PAIR:
					current_category.base_add_score += 15
					current_category.base_mult_score += 1
				CategoryData.Category.THREE_OF_A_KIND:
					current_category.base_add_score += 15
					current_category.base_mult_score += 1
			
			current_category.level += 1
			GameData.money -= 4
			
			_on_update_round_status.emit()


# Modify dice button
func dice_button_pressed():
	GameData.intermission = true
	self.visible = false
	face_display.visible = true
	await DiceManager.round_started() # Called solely for drawing dice
	DiceManager.toggle_all_dice(DiceManager.ENABLE)
	face_display.toggle_buttons(DiceManager.ENABLE)

func _on_dice_selected(dice: DiceInfo):
	if dice != current_dice or dice == null:
		if current_display != null:
			current_display.position.y += 32
			
		current_dice = dice
		current_display = DiceManager.get_display(current_dice)
		current_display.position.y -= 32
	else:
		current_display.position.y += 32
		
		current_dice = null
		current_display = null
	
	face_display.display_dice_faces(current_dice, current_display)
	#print("CURRENT DICE: ", current_dice)

func _on_face_modification_selected(value: int, face_index) -> void:
	if face_index != null:
		if GameData.money >= value:
			var dice_index: int = DiceManager.rolling_dice_list.find(current_dice)
			
			DiceManager.rolling_dice_list[dice_index].faces[face_index].face_value = value
			DiceManager.rolling_dice_list[dice_index].faces[face_index].face_texture = DiceData.FACE_TEXTURES[value - 1]
			
			# Update the current dice faces
			face_display.display_dice_faces(current_dice, current_display)
			#if current_dice.get_current_face() == DiceManager.rolling_dice_list[dice_index].faces[face_index]:
				#current_display.display_face(current_dice.get_current_face())
			
			GameData.money -= value
			_on_update_round_status.emit()

		# change value

func _on_type_modification_selected() -> void:
	if current_dice != null:
		if GameData.money >= 6:
			var random_index: int = randi_range(1, 3)
			var random_type: DiceData.DiceType = random_index as DiceData.DiceType
			var type_color: Color = Color.WHITE
			
			match random_type:
				DiceData.DiceType.RED:
					type_color = Color.RED
				DiceData.DiceType.BLUE:
					type_color = Color.CYAN
				DiceData.DiceType.GREEN:
					type_color = Color.GREEN
			
			var dice_index: int = DiceManager.rolling_dice_list.find(current_dice)
			DiceManager.rolling_dice_list[dice_index].dice_type = random_type
			DiceManager.rolling_dice_list[dice_index].dice_color = type_color
			current_display.modulate = type_color
			face_display.display_dice_faces(current_dice, current_display)
			
			GameData.money -= 6
			_on_update_round_status.emit()


func _shop_skip_button_pressed() -> void:
	GameData.intermission = false
	GameData._reset_round.emit()

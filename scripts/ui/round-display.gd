extends Sprite2D

var internal_counter = 0

func new_round() -> void:
	if internal_counter > 2:
		internal_counter = 0
		
	self.texture = DiceData.ROUND_TEXTURES[internal_counter]
	internal_counter += 1
		
	# this can also determine which boss is selected when its a round of 3?

# on clicked
	# show round timeline scene

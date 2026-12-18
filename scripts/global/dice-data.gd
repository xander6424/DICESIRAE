extends Node

const FACE_TEXTURES: Array[Texture2D] = [
	preload("uid://0g2hw2yi7ahj"),
	preload("uid://y5k4sgd7m0ax"),
	preload("uid://cgeuufgijyfrm"),
	preload("uid://b41ewysw5q5w8"),
	preload("uid://d0wtavxqx5a2a"),
	preload("uid://c78k2icikwp7g")
]
const ROUND_TEXTURES: Array[Texture2D] = [
	preload("uid://cbcsoair2ex4i"),
	preload("uid://eja8226ywppq"),
	preload("uid://b4bde5tuoyo1m")
]
const BOSS_TEXTURES: Array[Texture2D] = [
	preload("uid://wwy7udrhilml"), # Royalty
	preload("uid://cwtetkvqvkc5b"), # Tycoon
	preload("uid://dytya3ws2iy66"), # Hunger
	preload("uid://coe3osy6jfbeu"), # Clash
	preload("uid://bm32jegi4xg0w") # Luck
]

const DRAW_PILE_POSITION: Vector2 = Vector2(140.0, 85.0)
const DISCARD_PILE_POSITION: Vector2 = Vector2(-140.0, 85.0)

const HAND_POSITIONS: Array[Vector2] = [
	Vector2(-100.0, 0.0),
	Vector2(-50.0, 0.0),
	Vector2(0.0, 0.0),
	Vector2(50.0, 0.0),
	Vector2(100.0, 0.0)
	#Vector2(-100.0, 50.0)  Hypothetical 6th dice drawn?
]

const SAVED_POSITIONS: Array[Vector2] = [
	Vector2(-100.0, 50.0),
	Vector2(-50.0, 50.0),
	Vector2(0.0, 50.0),
	Vector2(50.0, 50.0),
	Vector2(100.0, 50.0)
]

# Stores dice info OR null for closed and opened slots
var dice_hand_slots: Array = []
var dice_saved_slots: Array = []

# Number of alterable faces on each dice
enum Size {
	D6 = 6, 
	D8 = 8, 
	D10 = 10, 
	D12 = 12, 
	D14 = 14, 
	D16 = 16, 
	D18 = 18, 
	D20 = 20
}

# The entire dice type (doesn't override face types)
enum DiceType {
	NORMAL, 
	
	RED, # Add value to mult score
	BLUE, # Add value to add score
	GREEN, # Add value to money
	#YELLOW, # ???
	
	#CRYSTAL, # Score dice no matter what
	#GHOST, # Score top and bottom dice faces in scoring
	#MITOSIS, # Dice duplicates and splits in two during rolling
	#VOID # Extra powerful but absorbs all other scored faces
}

# For individual dice faces
enum FaceType {
	NORMAL, 
	BLANK, 
	
	RUBY, # Add face to mult score
	DIAMOND, # Add face to add score
	GOLD, # ???
	EMERALD, # Add face to money
	
	SPRING, # Free reroll to undesired face
	PARTY, # Generate 1-10 randomly
	METAL, # Prioritize opposite side
	GLUE # Sticks to prioritize opposite side. (2 uses)
}

enum BossRound {
	ROYALTY,
	TYCOON,
	HUNGER,
	CLASH,
	LUCK
}

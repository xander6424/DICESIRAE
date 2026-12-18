extends Resource

class_name BossInfo

@export var boss_id: BossData.BossRound
@export var boss_name: String = ""
@export var boss_description: String = ""

func round_started() -> void: pass

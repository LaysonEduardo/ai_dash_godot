extends Node2D


func _ready() -> void:
	GameState.score_changed.connect(func(s: int) -> void: print("Score: ", s))

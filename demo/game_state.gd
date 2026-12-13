extends Node
## Global game state (autoload).

signal score_changed(score: int)

var score := 0


func add_score(amount: int) -> void:
	score += amount
	score_changed.emit(score)

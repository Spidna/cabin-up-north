extends Node

@export var nodeFiniteStateMachine : NodeFiniteStateMachine

## Use time and randomness to decide when to move again
var usedPatience : float
# max delta time before changing state
@export var maxPatience : float
# % of maxPatience, that usedPatience must reach before state can randomly change
@export var minPatience : float

func transition() -> void:
	

func _process(delta: float) -> void:
	if usedPatience < maxPatience * minPatience:
		return
	
	plan = randf() * (1.0 - minPatience)
	if usedPatience 
		pass

class_name NodeFiniteStateMachine
extends Node

# Define the on load state
@export var initialState : NodeState

# quick reference for node states
var nodeStates : Dictionary = {}
var currNodeState : NodeState
var currNodeStateName : String


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Build node state dictionary
	for child in get_children():
		if child is NodeState:
			# Looks like array definitions, but rather than an integer pointing
			# to each member, we're using strings?
			nodeStates[child.name.to_lower()] = child
	
	# Start initial state
	if initialState:
		initialState.enter()
		currNodeState = initialState


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if currNodeState:
		currNodeState.on_process(delta)

func _phyics_process(delta: float):
	if currNodeState:
		currNodeState.on_physics_process(delta)
	
	print("current state: ", currNodeState)

func transition_to(nodeStateName : String):
	# Tutorial uses currNodeState.name.to_lower(). Seems redundant?
	# If changing to same node, don't bother
	if nodeStateName == currNodeStateName:
		return
	
	# Look up node state in the dictionary
	var newNodeState = nodeStates.get(nodeStateName.to_lower())
	# If there's no such state, throw an error
	if !newNodeState:
		print_debug("Invalid nodeStateName: ", nodeStateName)
		return
	
	# Exit previous node
	if currNodeState:
		currNodeState.exit()
	
	# Update current node
	newNodeState.enter()
	currNodeState = newNodeState
	currNodeStateName = currNodeState.name.to_lower()

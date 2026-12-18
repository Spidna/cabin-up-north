
class_name GameInputEvents
extends Node


static func movementHorizontal()-> float:
	var direction : float = Input.get_axis("walkLeft", "walkRight")
	return direction

static func movementVertical()-> float:
	var direction : float = Input.get_axis("walkDown", "walkUp")
	return direction

static func interactInput()-> bool:
	var interacted : bool = Input.is_action_just_pressed("interact")
	return interacted

static func backInput()-> bool:
	var backed : bool = Input.is_action_just_pressed("back")
	return backed

static func pauseInput()-> bool:
	var start : bool = Input.is_action_just_pressed("pause")
	return start

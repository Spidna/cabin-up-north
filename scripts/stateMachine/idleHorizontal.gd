extends NodeState

@export var characterBody : CharacterBody2D
@export var velocity = characterBody.velocity

@export var animatedSprite : AnimatedSprite2D
@export var slowDown : int = 50

func on_process(delta : float):
	pass

func on_physics_process(delta : float):
	# Do remaining movement calcs
	var x = move_toward(velocity.x, 0, slowDown * delta)
	var y = move_toward(velocity.y, 0 , slowDown * delta)
	
	velocity.x = x
	velocity.y = y
	animatedSprite.play("idleHorizontal")
	characterBody.move_and_slide()


func enter():
	pass

func exit():
	pass

class_name State_Walk extends State

@export var move_speed : float = 100.0

@onready var idle: State = $"../Idle"
@onready var attack: State = $"../Attack"


## Que ocurre cuando el jugador entra en este estado?
func Enter() -> void:
	player.UpdateAnimation("walk")
	pass


## Que ocurre cuando el jugador sale este estado?
func Exit() -> void:
	pass

##Que sucede durante la actualización del proceso en este estado?
func Process( _delta: float) -> State:
	if player.direction == Vector2.ZERO:
		return idle
	
	player.velocity = player.direction * move_speed
	
	if player.SetDirection():
		player.UpdateAnimation("walk")
	
	return null

##Que sucede durante la actualización del proceso de fisica en este estado?
func Physics( _delta : float) -> State:
	return null

##Que sucede durante los ventos de entrada en este estado?
func HandleInput( _event: InputEvent) -> State:
	if _event.is_action_pressed("attack"):
		return attack
	if _event.is_action_pressed("interact"):
		PlayerManager.interact_pressed.emit()
	return null

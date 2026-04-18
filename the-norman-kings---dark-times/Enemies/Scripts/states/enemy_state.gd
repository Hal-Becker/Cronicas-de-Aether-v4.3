class_name EnemyState extends Node


##Almacena una referencia al enemigo al que pertenece este estado
var enemy : Enemy
var state_machine : EnemyStateMachine



func init () -> void:
	pass



func enter() -> void:
	pass



func exit() -> void:
	pass



func process (_delta : float)-> EnemyState:
	return null



func physics(_delta: float) -> EnemyState:
	return null

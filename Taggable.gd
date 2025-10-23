extends Node

@export var tags = []

func changeVisibility(isVisible : bool) -> void:
	get_parent().visible = isVisible
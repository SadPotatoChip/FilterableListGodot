# the reason this node exists is because it is a specific functionality of whatever else
# we don't have to care if its parent is a Node2D or Panel or HBoxContainer or whatever.
# we can just make it a child of anything, and it's gonna hide it. 
# This way any node anywhere can hold a list of tags

extends Node

@export var tags = []

func changeVisibility(isVisible : bool) -> void:
	get_parent().visible = isVisible
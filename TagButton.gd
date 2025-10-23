# this is the button that is generated from our tag list in TagSelector.gd

extends Button

class_name TagButton

var tag : String
var tagSelector : TagSelector

# we want to store relevant data when we make a new one
func initialize(tagText : String, selector : TagSelector):
	tag = tagText
	text = tagText;
	tagSelector = selector
        
# the code that handles the hiding/showing of elements logically belongs in TagSelector.gd
# from here we just notify it that a button was clicked, and it can do the rest
func _pressed():
	tagSelector.onTagButtonClicked(self)

func changeHighlight(isHighlighted : bool) -> void:
	if isHighlighted:
		modulate = Color.GREEN
	else :
		modulate = Color.WHITE
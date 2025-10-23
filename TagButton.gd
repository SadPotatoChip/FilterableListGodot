extends Button

class_name TagButton

var tag : String
var tagSelector : TagSelector

func initialize(tagText : String, selector : TagSelector):
	tag = tagText
	text = tagText;
	tagSelector = selector
        

func _pressed():
	tagSelector.onTagButtonClicked(self)

func changeHighlight(isHighlighted : bool) -> void:
	if isHighlighted:
		modulate = Color.GREEN
	else :
		modulate = Color.WHITE
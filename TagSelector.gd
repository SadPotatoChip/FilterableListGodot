#This is our controller class, it creates the filter buttons and manages what items are hidden/shown

extends Control

class_name TagSelector

@export var taggedElementsPaths = [] # this is all the items that could be shown
@export var labelsParent : HBoxContainer # this is where we'll put the buttons that we generate for filtering

var allTags = []
var taggedElements = []
var tagButtons = []
var activeTags = []

func _ready() -> void:
	collectAllTags()
	createTagFilterButtons()

func collectAllTags() -> void:
	for taggedChild in taggedElementsPaths:
		var taggedElement = get_node(taggedChild)
		taggedElements.append(taggedElement)

		for tag in taggedElement.tags:
			if !allTags.has(tag):
				allTags.append(tag)

func createTagFilterButtons() -> void:
	for tag in allTags:
		var tagButton = TagButton.new()
		tagButton.initialize(tag, self)
		labelsParent.add_child(tagButton)
					
		tagButtons.append(tagButton)

func onTagButtonClicked(clickedButton : TagButton) -> void:
	
	if !activeTags.has(clickedButton.tag):
		activeTags.append(clickedButton.tag)
	else:
		activeTags.erase(clickedButton.tag)
	
	for btn in tagButtons:
		btn.changeHighlight(activeTags.has(btn.tag))	
	
	filterTaggedObjects()

# this is what does the actual show/hide of elements
func filterTaggedObjects() -> void:
	# if nothing is selected, show everything
	if activeTags.is_empty():
		for e in taggedElements:
			e.changeVisibility(true)
		return
	
	for e in taggedElements:	
		var shouldShow = true

		# only show the element if it has all of the selected tags
		for t in activeTags:
			if !e.tags.has(t):
				shouldShow = false
				break

		e.changeVisibility(shouldShow)
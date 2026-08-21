extends "res://Scripts/PlayerMovement.gd"

@onready var interaction_detector: Area2D = $InteractionDetector

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact"):
		execute_interaction()

func execute_interaction() -> void:	
	var overlapping_areas = interaction_detector.get_overlapping_areas()
	
	for area in overlapping_areas:
		if area.has_method("interact"):
			area.interact()
		if area.has_method("event"):
			area.event()
		break

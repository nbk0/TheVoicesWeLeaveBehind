extends "res://Scripts/PlayerMovement.gd"

@onready var interaction_detector: Area2D = $InteractionDetector

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact"):
		execute_interaction()

func execute_interaction() -> void:
	print("Tasto premuto!") # Se non vedi questo, l'Input Map non funziona
	
	var overlapping_areas = interaction_detector.get_overlapping_areas()
	print("Aree trovate: ", overlapping_areas.size()) # Se stampando dice 0, il problema è nei Collision Layer
	
	for area in overlapping_areas:
		print("Trovato oggetto: ", area.get_parent().name)
		if area.has_method("interact"):
			area.interact()
			break

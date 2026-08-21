extends Area2D
@export var dialogID:String = ""

var dialogue_data:Dictionary = {}

func _ready() -> void:
	if FileAccess.file_exists("res://Scripts/GameDialogue.json"):
		var file = FileAccess.open("res://Scripts/GameDialogue.json", FileAccess.READ)
		var content = file.get_as_text()
		dialogue_data = JSON.parse_string(content)
		file.close()
	else:
		print("Errore: File JSON non trovato!")

func interact() -> void:
	if dialogue_data.has("Dialogues") and dialogue_data["Dialogues"].has(dialogID):
		var dialog = dialogue_data["Dialogues"][dialogID]
		for i in dialog["Text"]:
			print(dialog["NPCName"], ": ", i)
	else:
		print("Errore: Chiave dialog '", dialogID, "' non trovata nel JSON.")
	pass

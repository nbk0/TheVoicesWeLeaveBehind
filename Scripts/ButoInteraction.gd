extends Sprite2D

@export var npc_name: String = "buto"
@export_multiline var dialogue_text: Array[String] = [
	"sono buto",
	"e sono gay"
]

func interact():
	# Qui puoi avviare il tuo sistema di dialoghi (UI)
	print(npc_name, ": ", dialogue_text[0])

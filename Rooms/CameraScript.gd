extends Camera2D

@export var CameraTarget:Node2D

func _process(_delta) -> void:
	if CameraTarget:
		global_position = CameraTarget.global_position

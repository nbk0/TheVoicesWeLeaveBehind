extends CharacterBody2D

@export var movementSpeed:int = 64 #pixels/sec
@export var isRunning:bool = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var vel = Vector2.ZERO
	
	if Input.is_action_pressed("move_right"):
		vel.x += 1
	if Input.is_action_pressed("move_left"):
		vel.x -= 1
	if Input.is_action_pressed("move_down"):
		vel.y += 1
	if Input.is_action_pressed("move_up"):
		vel.y -= 1
		
	if Input.is_action_just_pressed("cancel") and not isRunning:
		isRunning = true
		print("running started")
	elif Input.is_action_just_released("cancel") and isRunning:
		isRunning = false
		print("running ended")
		
	if isRunning:
		movementSpeed = 128
	else:
		movementSpeed = 64
	
	if vel.length() > 0:
		vel = vel.normalized() * movementSpeed
		
		position += vel * delta
		
		move_and_slide()
		#$AnimatedSprite2D.play()
	#else:
		#$AnimatedSprite2D.stop()

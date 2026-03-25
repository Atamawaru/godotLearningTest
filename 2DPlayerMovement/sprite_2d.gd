extends Sprite2D

var movementSpeed=250
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	var direction = 0
	
	if Input.is_action_pressed("ui_left"):
		direction = -1
		print("pressing left")
	if Input.is_action_pressed("ui_right"):
		direction = 1
		print("pressing left")
	rotation += PI * direction * delta
	var velocity = Vector2.ZERO
	if Input.is_action_pressed("ui_up"):
		velocity = Vector2.UP.rotated(rotation) * delta * movementSpeed
		position += velocity * delta * movementSpeed
	if Input.is_action_pressed("ui_down"):
		velocity = Vector2.DOWN.rotated(rotation) * delta * movementSpeed
		position += velocity * delta * movementSpeed

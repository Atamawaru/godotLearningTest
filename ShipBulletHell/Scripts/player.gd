extends Sprite2D

var movementSpeed=250
@export var bullet: PackedScene
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	var direction = 0
	var velocity = Vector2.ZERO
	
	if Input.is_action_just_pressed("z"):
		var bullet_single = bullet.instantiate()
		add_sibling(bullet_single)
		bullet_single.rotation = rotation
		bullet_single.position = position
	
	if Input.is_action_pressed("ui_left"):
		direction = -1
		rotation += PI * direction * delta
	if Input.is_action_pressed("ui_right"):
		direction = 1
		rotation += PI * direction * delta
	if Input.is_action_pressed("ui_up"):
		velocity = Vector2.UP.rotated(rotation) * delta * movementSpeed
		position += velocity * delta * movementSpeed
	if Input.is_action_pressed("ui_down"):
		velocity = Vector2.DOWN.rotated(rotation) * delta * movementSpeed
		position += velocity * delta * movementSpeed
	

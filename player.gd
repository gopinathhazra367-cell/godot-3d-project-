extends MeshInstance3D

var speed := 6.0
var touch_dir := Vector2.ZERO

func _input(event: InputEvent) -> void:
	if event is InputEventScreenDrag:
		touch_dir = event.relative.normalized()
	elif event is InputEventScreenTouch and not event.pressed:
		touch_dir = Vector2.ZERO

func _process(delta: float) -> void:
	var key_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var move_input := key_dir if key_dir != Vector2.ZERO else touch_dir
	
	var direction := Vector3(move_input.x, 0, move_input.y).normalized()
	if direction:
		position += direction * speed * delta
		# প্লেয়ারকে মেঝের সীমানার ভেতরে রাখা
		position.x = clamp(position.x, -9.0, 9.0)
		position.z = clamp(position.z, -9.0, 9.0)

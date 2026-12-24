extends Node3D

signal movement_finished

@export var speed = 3.0

# 移動先
var target_position = Vector3(-2, 1.5, 0)
var is_transferring = false

func _process(delta):
	if is_transferring:
		return

	# 移動を計算、移動
	var direction = target_position - global_position
	var distance = direction.length()

	if distance > 0.05:
		direction = direction.normalized()
		global_position += direction * speed * delta

	else:
		global_position = target_position

func move_to_point(target_pos: Vector3):
	is_transferring = true
	var tween = create_tween()
	tween.tween_property(self, "global_position", target_pos, 1.5)
	tween.finished.connect(_on_transfer_finished)

func _on_transfer_finished():
	movement_finished.emit()
	queue_free()

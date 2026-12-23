extends Node3D

signal movement_finished

@export var speed = 3.0

# 移動先
var target_position = Vector3(-2, 1.5, 0)

func _process(delta):
	# 移動を計算、移動
	var direction = target_position - global_position
	var distance = direction.length()

	if distance > 0.05:
		direction = direction.normalized()
		global_position += direction * speed * delta

	else:
		global_position = target_position
		
		# もしRキーが押されたら
		if Input.is_action_just_pressed("respawn_doll"):
			# 処理完了を通知
			movement_finished.emit()
			
			# 人形を削除
			queue_free()

func move_to_point(target_pos: Vector3):
	var tween = create_tween()
	tween.tween_property(self, "global_position", target_pos, 1.5)
	tween.finished.connect(func(): visible = false)

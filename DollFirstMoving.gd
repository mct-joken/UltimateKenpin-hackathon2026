extends Node3D

@export var speed = 3.0

var target_position = Vector3(-1, 1.5, 0)


func _process(delta):

	# 現在位置から目的地への方向を計算
	var direction = target_position - global_position

	# 目的地までの距離
	var distance = direction.length()

	# 目的地に到着していなければ移動
	if distance > 0.05:

		direction = direction.normalized()

		global_position += direction * speed * delta

	else:
		global_position = target_position
		print("目的地に到着しました！")
		set_process(false)

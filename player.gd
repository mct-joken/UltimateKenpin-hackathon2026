extends CharacterBody3D

@export var speed = 5.0
@export var rotation_speed = 2.0

var gravity = 9.8

func _physics_process(delta):

	# 重力
	if not is_on_floor():
		velocity.y -= gravity * delta

	# 左右の回転
	if Input.is_action_pressed("turn_left"):
		rotation.y += rotation_speed * delta

	if Input.is_action_pressed("turn_right"):
		rotation.y -= rotation_speed * delta

	# キャラクターの前方向と右方向を取得
	var forward = -global_transform.basis.z
	var right = global_transform.basis.x

	# WASDによる移動方向
	var direction = Vector3.ZERO

	if Input.is_action_pressed("move_forward"):
		direction += forward

	if Input.is_action_pressed("move_back"):
		direction -= forward

	if Input.is_action_pressed("move_right"):
		direction += right

	if Input.is_action_pressed("move_left"):
		direction -= right

	# 斜め移動の速度調整
	direction = direction.normalized()

	# 移動速度
	velocity.x = direction.x * speed
	velocity.z = direction.z * speed

	move_and_slide()

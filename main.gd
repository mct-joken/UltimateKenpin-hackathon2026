extends Node

@onready var hassou_button: Area3D = $HassouButton
@onready var haiki_button: Area3D = $HaikiButton
@onready var target: MeshInstance3D = $ningyo
# 初期位置、発送する位置、廃棄する位置
@onready var start_position: Marker3D = $SpawnPoint
@onready var hassou_point: Marker3D = $HassouPoint
@onready var haiki_point: Marker3D = $HaikiPoint

var is_moving := false

func _ready() -> void:
	# 初期位置に移動
	target.global_position = start_position.global_position
	# 2つのボタンの シグナルを受け取ったらそれぞれの関数を呼ぶ
	hassou_button.pressed.connect(_on_hassou_button_pressed)
	haiki_button.pressed.connect(_on_haiki_button_pressed)

func _on_hassou_button_pressed() -> void:
	move_target(hassou_point.global_position)

func _on_haiki_button_pressed() -> void:
	move_target(haiki_point.global_position)

# 物体を指定ポイントまで動かす
func move_target(destination_pos: Vector3) -> void:
	if is_moving:
		return
	is_moving = true
	
	# 初期位置に戻して表示させる
	target.global_position = start_position.global_position
	target.visible = true
	
	var tween := create_tween()
	tween.tween_property(target, "global_position", destination_pos, 3.0)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_IN_OUT)
	
	tween.tween_callback(func():
		target.visible = false
		is_moving = false
	)

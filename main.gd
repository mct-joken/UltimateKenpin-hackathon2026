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
	# 2つのボタンの pressed シグナルを受け取ったら同じ関数を呼ぶ
	hassou_button.pressed.connect(_on_hassou_button_pressed)
	haiki_button.pressed.connect(_on_haiki_button_pressed)

func _on_hassou_button_pressed() -> void:
	if is_moving or not is_instance_valid(target):
		return
	is_moving = true
	
	# Tweenを使って「ゆっくり移動して、終わったら消える」アニメーションを作る
	var tween := create_tween()
	# 3.0秒かけてdestinationの位置まで移動（TransSine / EaseInOut で滑らかに）
	tween.tween_property(target, "global_position", hassou_point.global_position, 3.0)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_IN_OUT)
	
	# 移動が終わったらターゲットを消す
	tween.tween_callback(target.queue_free)
	
func _on_haiki_button_pressed() -> void:
	if is_moving or not is_instance_valid(target):
		return
	is_moving = true
	
	# Tweenを使って「ゆっくり移動して、終わったら消える」アニメーションを作る
	var tween := create_tween()
	# 3.0秒かけてdestinationの位置まで移動（TransSine / EaseInOut で滑らかに）
	tween.tween_property(target, "global_position", haiki_point.global_position, 3.0)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_IN_OUT)
	
	# 移動が終わったらターゲットを消す
	tween.tween_callback(target.queue_free)

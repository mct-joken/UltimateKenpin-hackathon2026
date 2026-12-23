extends Node3D

@export var doll_origin: Marker3D
@export var doll_point: Marker3D
@export var hassou_point: Marker3D
@export var haiki_point: Marker3D
# 人形の種類; インスペクタから増やしたり名前変えたりできるはず
@export var doll_dict: Dictionary[String, PackedScene] = {}

var spawn_count = 0
# いまフィールドにいる人形を覚えておく
var current_doll = null
# チーズ側（main経由）へ中継するためのシグナルを追加
signal doll_transfer_finished

func _ready():
	spawn_doll()

func spawn_doll(doll_name: String = ""):
	if doll_dict.is_empty():
		push_error("人形の辞書が空です！")
		return
		
	var selected_name: String
	var selected_doll: PackedScene
	
	if doll_name == "":
		# 名前が指定されなければランダム（値の配列から選ぶ）
		selected_name = doll_dict.keys().pick_random()
		selected_doll = doll_dict[selected_name]
	elif doll_dict.has(doll_name):
		# 指定された名前のシーンを取得
		selected_name = doll_name
		selected_doll = doll_dict[selected_name]
	else:
		push_error("指定された人形が見つかりません: " + doll_name)
		return

	# Godot側でインスペクターのシーンに人形のシーンを登録
	var new_doll = selected_doll.instantiate()
	# 人形を出現させる
	add_child(new_doll)
	# 出現させる場所(ベルトコンベアの入口)
	new_doll.global_position = doll_origin.global_position
	# 人形の移動完了Signalを受け取る
	new_doll.movement_finished.connect(_on_doll_finished)
	# 目的地を設定
	new_doll.target_position = doll_point.global_position
	# 人形を記録
	current_doll = new_doll
	spawn_count += 1
	print("「", selected_name, "」が選ばれました！ 現在の出現数: ", spawn_count)

func send_doll_to(target_pos: Vector3):
	if current_doll != null:
		current_doll.move_to_point(target_pos)

func _on_doll_finished():
	print("人形の処理が完了しました！")
	current_doll = null
	# ここで外に知らせる
	doll_transfer_finished.emit()
	# 1秒待つ
	# await get_tree().create_timer(1.0).timeout
	# 次の人形を出現
	# spawn_doll()

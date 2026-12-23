extends Node3D

@export var doll_scene: PackedScene

var spawn_count = 0

func _ready():
	spawn_doll()

func spawn_doll():
	# Godot側でインスペクターのシーンに人形のシーンを登録
	var new_doll = doll_scene.instantiate()
	
	# 人形を出現させる
	add_child(new_doll)
	
	# 出現させる場所(ベルトコンベアの入口)
	new_doll.global_position = Vector3(-7, 1.5, 0)

	# 人形の移動完了Signalを受け取る
	new_doll.movement_finished.connect(_on_doll_finished)

	# 目的地を設定
	new_doll.target_position = Vector3(-2, 1.5, 0)

	spawn_count += 1

	print("人形を出現させました。現在の出現数:", spawn_count)


func _on_doll_finished():
	
	print("人形の処理が完了しました！")
	
	# 1秒待つ
	await get_tree().create_timer(1.0).timeout
	
	# 次の人形を出現
	spawn_doll()

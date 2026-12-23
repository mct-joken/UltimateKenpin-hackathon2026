extends Area3D

# ボタンが押されたことを外に知らせる独自のシグナル
signal button_pressed

# 一度押されたら連続で反応しないようにするフラグ
var is_pressed := false

func _ready() -> void:
	# 誰かがこのArea3Dに入ったときのシグナルを自分自身の関数に接続
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node3D) -> void:
	# すでに押されていたら何もしない
	if is_pressed:
		return
	
	# プレイヤー（CharacterBody3Dなど）が乗ったときだけ反応させたい場合はここで判定
	# とりあえずテスト用に「何かが入ったら」反応する形にしています
	if body is CharacterBody3D: # もし動かなければこのif文を外してください
		is_pressed = true
		button_pressed.emit()
		print(name, " が押されました！")

func other_button_pressed() -> void:
	is_pressed = true
	print("もう一方のボタンが押されたため", name, "が無効になりました")

func reset_button() -> void:
	is_pressed = false
	print(name, " がリセットされました")

extends CanvasLayer

# ノードへの参照を取得（ノード名が違う場合は合わせてください）
@onready var start_screen = $StartScreen
@onready var status_label = $StatusLabel

func _ready():
	# 念のため、開始時はスタート画面を表示、ラベルを非表示にしておく
	start_screen.visible = true
	status_label.visible = false
	
	# スタート画面が出ている間、3D側のキャラ操作などを止めたい場合
	get_tree().paused = true

# スタートボタンが押されたときに呼ばれる関数
func _on_start_button_pressed():
	# スタート画面を閉じる（非表示にする）
	start_screen.visible = false
	
	# 右上の「ゲーム開始」テキストを表示する
	status_label.visible = true
	
	# ゲームのポーズを解除する
	# get_tree().paused = false

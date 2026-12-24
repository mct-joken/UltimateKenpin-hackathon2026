extends Node

func _ready():
	$HassouButton.button_pressed.connect(
		func():
			$DollSpawner.send_doll_to($HassouPoint.global_position)
			$HaikiButton.other_button_pressed()
	)
	$HaikiButton.button_pressed.connect(
		func():
			$DollSpawner.send_doll_to($HaikiPoint.global_position)
			$HassouButton.other_button_pressed()
	)
	# 人形の転送が終わったら、両方のボタンをリセットする
	$DollSpawner.doll_transfer_finished.connect(
		func():
			$DollSpawner.play_random_sound()
			$HassouButton.reset_button()
			$HaikiButton.reset_button()
			await get_tree().create_timer(0.1).timeout
			$DollSpawner.spawn_doll("")
	)

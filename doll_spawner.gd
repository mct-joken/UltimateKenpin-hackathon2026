extends Node3D

@export var doll_scene: PackedScene

func _ready():
	
	spawn_doll()

func spawn_doll():
	
	var new_doll = doll_scene.instantiate()
	
	# 召喚
	add_child(new_doll)
	
	# 基準は(0,0,0)なので、dollスポナーの位置は必ず(0,0,0)にして以下のベクトルをいじって 
	new_doll.position = Vector3(-10, 1.5, 0)

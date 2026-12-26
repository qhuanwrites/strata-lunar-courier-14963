extends Node2D
## 起始工程：只有一块地面和一个能左右走、单段跳的玩家。
## 你的任务：按 problem/01_原始需求.md 完成二段跳、移动平台、包裹、计时与 5 关。

func _ready() -> void:
	# 地面
	var floor_body := StaticBody2D.new()
	floor_body.position = Vector2(640, 650)
	var shape := CollisionShape2D.new()
	var rect := RectangleShape2D.new()
	rect.size = Vector2(1280, 60)
	shape.shape = rect
	floor_body.add_child(shape)
	add_child(floor_body)
	# 玩家
	var player := CharacterBody2D.new()
	player.set_script(load("res://scripts/player.gd"))
	player.position = Vector2(120, 580)
	add_child(player)

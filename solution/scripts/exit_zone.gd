extends Area2D
## 终点舱：玩家进入且包裹全部收集后过关。

signal player_entered

func _ready() -> void:
	var shape := CollisionShape2D.new()
	var circle := CircleShape2D.new()
	circle.radius = 26.0
	shape.shape = circle
	add_child(shape)
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node) -> void:
	if body is CharacterBody2D:
		player_entered.emit()

func _draw() -> void:
	draw_circle(Vector2.ZERO, 26.0, Color(0.2, 0.9, 0.5, 0.35))
	draw_arc(Vector2.ZERO, 26.0, 0.0, TAU, 32, Color(0.3, 1.0, 0.6), 3.0)

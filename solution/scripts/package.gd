extends Area2D
## 包裹：玩家碰到即收集。

signal collected(package: Node)

func _ready() -> void:
	var shape := CollisionShape2D.new()
	var circle := CircleShape2D.new()
	circle.radius = 14.0
	shape.shape = circle
	add_child(shape)
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node) -> void:
	if body is CharacterBody2D:
		collected.emit(self)
		queue_free()

func _draw() -> void:
	draw_rect(Rect2(-10, -10, 20, 20), Color(1.0, 0.85, 0.2))
	draw_rect(Rect2(-10, -2, 20, 4), Color(0.8, 0.5, 0.1))
	draw_rect(Rect2(-2, -10, 4, 20), Color(0.8, 0.5, 0.1))

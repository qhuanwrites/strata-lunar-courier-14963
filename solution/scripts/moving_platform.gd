extends AnimatableBody2D
## 移动平台：在 from_point 与 to_point 之间往返移动（中心点坐标）。

var from_point := Vector2.ZERO
var to_point := Vector2.ZERO
var speed := 80.0
var size := Vector2(120, 20)
var direction := 1
var t := 0.0
var _shape: CollisionShape2D

func configure(p_size: Vector2, p_from: Vector2, p_to: Vector2, p_speed: float) -> void:
	size = p_size
	from_point = p_from
	to_point = p_to
	speed = p_speed
	global_position = from_point

func _ready() -> void:
	sync_to_physics = true
	_shape = CollisionShape2D.new()
	var rect := RectangleShape2D.new()
	rect.size = size
	_shape.shape = rect
	add_child(_shape)
	global_position = from_point

func _physics_process(delta: float) -> void:
	var span := to_point - from_point
	var length := span.length()
	if length <= 0.001:
		return
	t += (speed * delta / length) * direction
	if t >= 1.0:
		t = 1.0
		direction = -1
	elif t <= 0.0:
		t = 0.0
		direction = 1
	global_position = from_point + span * t
	queue_redraw()

func _draw() -> void:
	draw_rect(Rect2(-size.x / 2.0, -size.y / 2.0, size.x, size.y), Color(0.35, 0.75, 0.95))
	draw_rect(Rect2(-size.x / 2.0, -size.y / 2.0, size.x, 4), Color(0.8, 0.95, 1.0))

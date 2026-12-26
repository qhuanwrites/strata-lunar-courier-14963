extends CharacterBody2D
## 起始玩家：左右移动 + 单段跳（还没有二段跳）。

const SPEED := 260.0
const GRAVITY := 1200.0
const JUMP_VELOCITY := -420.0

func _ready() -> void:
	var shape := CollisionShape2D.new()
	var rect := RectangleShape2D.new()
	rect.size = Vector2(24, 32)
	shape.shape = rect
	add_child(shape)

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += GRAVITY * delta
	var dir := Input.get_axis("ui_left", "ui_right")
	velocity.x = dir * SPEED
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	move_and_slide()

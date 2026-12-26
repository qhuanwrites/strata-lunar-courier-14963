extends CharacterBody2D
## 月面快递员：玩家角色（宇航员）。
## 左右移动 + 跳跃 + 二段跳；落地后跳跃次数重置。

const SPEED := 260.0
const ACCEL := 1800.0
const FRICTION := 2200.0
const GRAVITY := 1200.0
const JUMP_VELOCITY := -420.0
const DOUBLE_JUMP_VELOCITY := -360.0
const MAX_JUMPS := 2
const FALL_Y := 900.0

signal jumped(jumps_left: int)
signal landed

var jumps_left := MAX_JUMPS
var facing := 1
var was_on_floor := false
var fell := false

func _ready() -> void:
	var shape := CollisionShape2D.new()
	var rect := RectangleShape2D.new()
	rect.size = Vector2(24, 32)
	shape.shape = rect
	add_child(shape)

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += GRAVITY * delta
	var dir := _input_dir()
	if dir != 0.0:
		velocity.x = move_toward(velocity.x, dir * SPEED, ACCEL * delta)
		facing = sign(dir)
	else:
		velocity.x = move_toward(velocity.x, 0.0, FRICTION * delta)
	if _jump_pressed():
		try_jump()
	move_and_slide()
	if is_on_floor():
		if not was_on_floor:
			landed.emit()
		jumps_left = MAX_JUMPS
	was_on_floor = is_on_floor()
	if global_position.y > FALL_Y:
		fell = true
	queue_redraw()

func _input_dir() -> float:
	var dir := Input.get_axis("ui_left", "ui_right")
	if dir == 0.0:
		var left := Input.is_key_pressed(KEY_A)
		var right := Input.is_key_pressed(KEY_D)
		dir = (1.0 if right else 0.0) - (1.0 if left else 0.0)
	return dir

func _jump_pressed() -> bool:
	return Input.is_action_just_pressed("ui_accept") or Input.is_action_just_pressed("ui_up")

## 尝试起跳：第一次用 JUMP_VELOCITY，空中第二次用 DOUBLE_JUMP_VELOCITY（更低）。
func try_jump() -> bool:
	if jumps_left <= 0:
		return false
	if jumps_left == MAX_JUMPS:
		velocity.y = JUMP_VELOCITY
	else:
		velocity.y = DOUBLE_JUMP_VELOCITY
	jumps_left -= 1
	jumped.emit(jumps_left)
	return true

func _draw() -> void:
	# 背包
	draw_rect(Rect2(-facing * 14 - 4, -6, 8, 14), Color(0.55, 0.6, 0.7))
	# 宇航服
	draw_rect(Rect2(-11, -8, 22, 24), Color(0.95, 0.55, 0.15))
	# 头盔
	draw_circle(Vector2(0, -12), 11.0, Color(0.92, 0.95, 1.0))
	# 面罩
	draw_circle(Vector2(facing * 3, -12), 6.0, Color(0.15, 0.25, 0.45))

extends GutTest
## 验收项 1：跳跃与二段跳（test_jump.gd）

const PlayerScript = preload("res://scripts/player.gd")


func _make_player() -> CharacterBody2D:
	var p = PlayerScript.new()
	add_child_autofree(p)
	return p


func test_player_starts_with_two_jumps():
	var p = _make_player()
	assert_eq(p.jumps_left, 2, "落地状态应有 2 次跳跃机会")


func test_first_jump_uses_full_jump_velocity():
	var p = _make_player()
	var ok = p.try_jump()
	assert_true(ok, "第一次跳跃应成功")
	assert_eq(p.velocity.y, p.JUMP_VELOCITY, "第一次跳跃速度 = JUMP_VELOCITY")
	assert_eq(p.jumps_left, 1, "第一次跳跃后剩 1 次")


func test_double_jump_is_lower_than_first():
	var p = _make_player()
	p.try_jump()
	var first = p.velocity.y
	p.try_jump()
	var second = p.velocity.y
	assert_lt(abs(second), abs(first), "二段跳速度绝对值应小于第一跳（跳得更低）")


func test_no_third_jump():
	var p = _make_player()
	assert_true(p.try_jump())
	assert_true(p.try_jump())
	assert_false(p.try_jump(), "第三次跳跃应被忽略")
	assert_eq(p.jumps_left, 0)


func test_landing_resets_jumps():
	var floor_body = StaticBody2D.new()
	var cs = CollisionShape2D.new()
	var rect = RectangleShape2D.new()
	rect.size = Vector2(400, 40)
	cs.shape = rect
	floor_body.add_child(cs)
	floor_body.position = Vector2(200, 300)
	add_child_autofree(floor_body)
	var p = _make_player()
	p.position = Vector2(200, 240)
	for i in 60:
		await get_tree().physics_frame
	assert_true(p.is_on_floor(), "玩家应落到地面")
	assert_eq(p.jumps_left, 2, "落地后跳跃次数重置为 2")


func test_double_jump_then_land_resets():
	var floor_body = StaticBody2D.new()
	var cs = CollisionShape2D.new()
	var rect = RectangleShape2D.new()
	rect.size = Vector2(400, 40)
	cs.shape = rect
	floor_body.add_child(cs)
	floor_body.position = Vector2(200, 300)
	add_child_autofree(floor_body)
	var p = _make_player()
	p.position = Vector2(200, 240)
	for i in 60:
		await get_tree().physics_frame
	assert_true(p.is_on_floor())
	p.try_jump()
	p.try_jump()
	assert_eq(p.jumps_left, 0)
	for i in 90:
		await get_tree().physics_frame
	assert_true(p.is_on_floor(), "二段跳后应落回地面")
	assert_eq(p.jumps_left, 2, "再次落地后跳跃次数重置")

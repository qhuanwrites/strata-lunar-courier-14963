extends GutTest
## 验收项 2：移动平台（test_platform.gd）

const MovingPlatformScript = preload("res://scripts/moving_platform.gd")
const PlayerScript = preload("res://scripts/player.gd")


func test_platform_moves_toward_target():
	var mp = MovingPlatformScript.new()
	mp.configure(Vector2(120, 20), Vector2(0, 0), Vector2(120, 0), 120.0)
	add_child_autofree(mp)
	var x0 = mp.global_position.x
	for i in 10:
		await get_tree().physics_frame
	assert_gt(mp.global_position.x, x0, "平台应朝目标点移动")


func test_platform_reverses_at_end():
	var mp = MovingPlatformScript.new()
	mp.configure(Vector2(120, 20), Vector2(0, 0), Vector2(60, 0), 600.0)
	add_child_autofree(mp)
	var saw_backwards = false
	for i in 30:
		await get_tree().physics_frame
		if mp.direction == -1:
			saw_backwards = true
	assert_true(saw_backwards, "到达终点后应反向")
	assert_gte(mp.global_position.x, 0.0, "不越过起点")
	assert_lte(mp.global_position.x, 60.0, "不越过终点")


func test_vertical_platform_moves_up():
	var mp = MovingPlatformScript.new()
	mp.configure(Vector2(120, 20), Vector2(0, 500), Vector2(0, 400), 100.0)
	add_child_autofree(mp)
	var y0 = mp.global_position.y
	for i in 10:
		await get_tree().physics_frame
	assert_lt(mp.global_position.y, y0, "竖直平台应向上移动")


func test_player_rides_moving_platform():
	var mp = MovingPlatformScript.new()
	mp.configure(Vector2(200, 20), Vector2(0, 300), Vector2(200, 300), 100.0)
	add_child_autofree(mp)
	var p = PlayerScript.new()
	add_child_autofree(p)
	p.position = Vector2(0, 270)
	for i in 30:
		await get_tree().physics_frame
	assert_gt(p.global_position.x, 20.0, "站在移动平台上的玩家应被平台带着走")

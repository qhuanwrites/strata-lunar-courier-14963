extends GutTest
## 验收项 4：关卡、计时与过关（test_level.gd）

const LevelsScript = preload("res://scripts/levels.gd")
const GameScript = preload("res://scripts/game.gd")


func test_five_levels_defined():
	assert_eq(LevelsScript.LEVELS.size(), 5, "应有 5 关")


func test_every_level_has_required_fields():
	for i in LevelsScript.LEVELS.size():
		var lv = LevelsScript.LEVELS[i]
		assert_true(lv.has("platforms"), "第 %d 关有 platforms" % (i + 1))
		assert_true(lv.has("movers"), "第 %d 关有 movers" % (i + 1))
		assert_true(lv.has("packages"), "第 %d 关有 packages" % (i + 1))
		assert_true(lv.has("exit"), "第 %d 关有 exit" % (i + 1))
		assert_true(lv.has("start"), "第 %d 关有 start" % (i + 1))
		assert_gt(lv["packages"].size(), 0, "第 %d 关至少 1 个包裹" % (i + 1))


func test_levels_with_moving_platforms():
	var with_movers = 0
	for lv in LevelsScript.LEVELS:
		if lv["movers"].size() > 0:
			with_movers += 1
	assert_gte(with_movers, 4, "至少 4 关含移动平台")


func test_game_loads_first_level():
	var g = GameScript.new()
	add_child_autofree(g)
	await get_tree().process_frame
	assert_eq(g.level_index, 0)
	assert_eq(g.total_packages, LevelsScript.LEVELS[0]["packages"].size())
	assert_eq(g.collected, 0)
	assert_eq(g.state, "playing")


func test_timer_runs_while_playing():
	var g = GameScript.new()
	add_child_autofree(g)
	await get_tree().process_frame
	await get_tree().process_frame
	await get_tree().process_frame
	assert_gt(g.elapsed, 0.0, "游戏中计时器应在走")


func test_exit_blocked_when_packages_missing():
	var g = GameScript.new()
	add_child_autofree(g)
	await get_tree().process_frame
	g._on_exit_entered()
	assert_eq(g.state, "playing", "包裹没集齐时不能过关")


func test_level_completes_when_all_packages_collected():
	var g = GameScript.new()
	add_child_autofree(g)
	await get_tree().process_frame
	for i in g.total_packages:
		g._on_package_collected(null)
	g._on_exit_entered()
	assert_eq(g.state, "level_complete", "集齐包裹并到出口应过关")
	assert_eq(g.collected, g.total_packages)


func test_next_level_advances_and_finishes_game():
	var g = GameScript.new()
	add_child_autofree(g)
	await get_tree().process_frame
	for i in LevelsScript.LEVELS.size():
		for j in g.total_packages:
			g._on_package_collected(null)
		g._on_exit_entered()
		assert_eq(g.state, "level_complete")
		g.next_level()
		await get_tree().process_frame
	assert_eq(g.state, "game_complete", "5 关全部通过后进入通关状态")

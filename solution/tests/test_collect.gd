extends GutTest
## 验收项 3：包裹收集（test_collect.gd）

const PackageScript = preload("res://scripts/package.gd")
const PlayerScript = preload("res://scripts/player.gd")

var _hits: Array = []

func before_each() -> void:
	_hits = []

func _on_pkg_collected(p) -> void:
	_hits.append(p)


func test_package_emits_collected_when_player_touches():
	var pkg = PackageScript.new()
	add_child_autofree(pkg)
	pkg.position = Vector2(100, 100)
	pkg.collected.connect(_on_pkg_collected)
	var p = PlayerScript.new()
	add_child_autofree(p)
	p.position = Vector2(100, 100)
	for i in 4:
		await get_tree().physics_frame
	assert_eq(_hits.size(), 1, "玩家碰到包裹应触发 collected 信号")


func test_package_not_collected_without_player():
	var pkg = PackageScript.new()
	add_child_autofree(pkg)
	pkg.position = Vector2(100, 100)
	pkg.collected.connect(_on_pkg_collected)
	for i in 5:
		await get_tree().physics_frame
	assert_eq(_hits.size(), 0, "没有玩家碰到时不应收集")


func test_collected_package_is_removed():
	var pkg = PackageScript.new()
	add_child_autofree(pkg)
	pkg.position = Vector2(100, 100)
	var p = PlayerScript.new()
	add_child_autofree(p)
	p.position = Vector2(100, 100)
	for i in 4:
		await get_tree().physics_frame
	await get_tree().process_frame
	assert_true(not is_instance_valid(pkg), "收集后的包裹应被移除")

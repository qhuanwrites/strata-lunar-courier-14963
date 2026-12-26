extends Node2D
## 月面快递员 · 主控制器：加载 5 关、计时、包裹计数、过关与通关。

signal level_completed(level_index: int, time_sec: float)
signal package_collected(collected: int, total: int)
signal game_completed(total_time: float)

const LevelsScript = preload("res://scripts/levels.gd")
const PlayerScript = preload("res://scripts/player.gd")
const MovingPlatformScript = preload("res://scripts/moving_platform.gd")
const PackageScript = preload("res://scripts/package.gd")
const ExitZoneScript = preload("res://scripts/exit_zone.gd")
const HudScript = preload("res://scripts/hud.gd")

var level_index := 0
var state := "playing"
var elapsed := 0.0
var total_time := 0.0
var collected := 0
var total_packages := 0
var best_times := {}
var level_root: Node2D
var player: CharacterBody2D
var exit_zone: Area2D
var hud: CanvasLayer
var camera: Camera2D

func _ready() -> void:
	_build_background()
	hud = HudScript.new()
	add_child(hud)
	load_level(0)
	if OS.get_cmdline_user_args().has("--shots"):
		_run_shots()

func _save_shot(name: String) -> void:
	var dir := ProjectSettings.globalize_path("res://screenshots")
	DirAccess.make_dir_recursive_absolute(dir)
	var img := get_viewport().get_texture().get_image()
	img.save_png(dir.path_join(name))
	print("SHOT ", name)

func _run_shots() -> void:
	await get_tree().process_frame
	await get_tree().process_frame
	await RenderingServer.frame_post_draw
	_save_shot("01_level1_start.png")
	_on_package_collected(null)
	await get_tree().process_frame
	await RenderingServer.frame_post_draw
	_save_shot("02_level1_package_collected.png")
	load_level(1)
	await get_tree().process_frame
	await get_tree().process_frame
	await RenderingServer.frame_post_draw
	_save_shot("03_level2_moving_platform.png")
	load_level(2)
	await get_tree().process_frame
	await get_tree().process_frame
	await RenderingServer.frame_post_draw
	_save_shot("04_level3_elevator.png")
	load_level(3)
	await get_tree().process_frame
	await get_tree().process_frame
	await RenderingServer.frame_post_draw
	_save_shot("05_level4_maze.png")
	load_level(4)
	await get_tree().process_frame
	await get_tree().process_frame
	await RenderingServer.frame_post_draw
	_save_shot("06_level5_final.png")
	load_level(0)
	await get_tree().process_frame
	for i in total_packages:
		_on_package_collected(null)
	_on_exit_entered()
	await get_tree().process_frame
	await RenderingServer.frame_post_draw
	_save_shot("07_level_complete.png")
	get_tree().quit()

func _process(delta: float) -> void:
	if state == "playing":
		elapsed += delta
		if hud:
			hud.set_time(elapsed)
		if player and player.fell:
			restart_level()

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_R:
			restart_level()
		elif event.keycode == KEY_ENTER or event.keycode == KEY_KP_ENTER or event.keycode == KEY_SPACE:
			if state == "level_complete":
				next_level()
			elif state == "game_complete":
				load_level(0)

func load_level(index: int) -> void:
	level_index = index
	state = "playing"
	elapsed = 0.0
	collected = 0
	if level_root != null:
		level_root.queue_free()
	level_root = Node2D.new()
	level_root.name = "Level"
	add_child(level_root)
	var data: Dictionary = LevelsScript.LEVELS[index]
	total_packages = data["packages"].size()
	for p in data["platforms"]:
		_add_static_platform(p)
	for m in data.get("movers", []):
		var mp := MovingPlatformScript.new()
		mp.configure(m["size"], m["pos"], m["to"], m["speed"])
		level_root.add_child(mp)
	for pos in data["packages"]:
		var pkg := PackageScript.new()
		pkg.position = pos
		level_root.add_child(pkg)
		pkg.collected.connect(_on_package_collected)
	exit_zone = ExitZoneScript.new()
	exit_zone.position = data["exit"]
	level_root.add_child(exit_zone)
	exit_zone.player_entered.connect(_on_exit_entered)
	player = PlayerScript.new()
	player.position = data["start"]
	level_root.add_child(player)
	camera = Camera2D.new()
	camera.position_smoothing_enabled = true
	camera.position_smoothing_speed = 8.0
	var max_x := 0.0
	for p in data["platforms"]:
		max_x = max(max_x, p[0] + p[2])
	camera.limit_left = 0
	camera.limit_right = int(max_x)
	camera.limit_top = -200
	camera.limit_bottom = 720
	player.add_child(camera)
	camera.make_current()
	if hud:
		hud.set_level(index, LevelsScript.LEVELS.size(), data["name"], data.get("hint", ""))
		hud.set_packages(0, total_packages)
		hud.set_time(0.0)
		hud.hide_overlay()

func restart_level() -> void:
	load_level(level_index)

func next_level() -> void:
	if level_index + 1 < LevelsScript.LEVELS.size():
		load_level(level_index + 1)
	else:
		state = "game_complete"
		game_completed.emit(total_time)
		if hud:
			hud.show_game_complete(total_time)

func _add_static_platform(p: Array) -> void:
	var x: float = p[0]
	var y: float = p[1]
	var w: float = p[2]
	var h: float = p[3]
	var body := StaticBody2D.new()
	body.position = Vector2(x + w / 2.0, y + h / 2.0)
	var shape := CollisionShape2D.new()
	var rect := RectangleShape2D.new()
	rect.size = Vector2(w, h)
	shape.shape = rect
	body.add_child(shape)
	var visual := ColorRect.new()
	visual.color = Color(0.42, 0.47, 0.58)
	visual.position = Vector2(-w / 2.0, -h / 2.0)
	visual.size = Vector2(w, h)
	body.add_child(visual)
	var top := ColorRect.new()
	top.color = Color(0.72, 0.8, 0.95)
	top.position = Vector2(-w / 2.0, -h / 2.0)
	top.size = Vector2(w, 4)
	body.add_child(top)
	level_root.add_child(body)

func _on_package_collected(_pkg: Node) -> void:
	collected += 1
	package_collected.emit(collected, total_packages)
	if hud:
		hud.set_packages(collected, total_packages)

func _on_exit_entered() -> void:
	if state != "playing":
		return
	if collected < total_packages:
		if hud:
			hud.show_hint("还有 %d 个包裹没收集" % (total_packages - collected))
		return
	state = "level_complete"
	var t := elapsed
	total_time += t
	if not best_times.has(level_index) or t < best_times[level_index]:
		best_times[level_index] = t
	level_completed.emit(level_index, t)
	if hud:
		hud.show_level_complete(level_index, t, best_times[level_index])

func _build_background() -> void:
	var bg := ColorRect.new()
	bg.color = Color(0.04, 0.05, 0.12)
	bg.position = Vector2(-2000, -2000)
	bg.size = Vector2(8000, 5000)
	bg.z_index = -10
	add_child(bg)
	var rng := RandomNumberGenerator.new()
	rng.seed = 42
	for i in 120:
		var s := ColorRect.new()
		s.color = Color(1, 1, 1, 0.7)
		s.position = Vector2(rng.randf_range(0, 4000), rng.randf_range(0, 700))
		s.size = Vector2(2, 2)
		s.z_index = -9
		add_child(s)

extends CanvasLayer
## HUD：关卡名、包裹计数、计时、提示与过关面板。

var level_label: Label
var package_label: Label
var time_label: Label
var hint_label: Label
var overlay: ColorRect
var overlay_title: Label
var overlay_detail: Label

func _ready() -> void:
	var font := SystemFont.new()
	font.font_names = PackedStringArray(["Microsoft YaHei", "SimHei", "Noto Sans CJK SC", "sans-serif"])
	level_label = _label("", Vector2(24, 16), 24, font)
	package_label = _label("", Vector2(24, 48), 24, font)
	time_label = _label("", Vector2(24, 80), 24, font)
	hint_label = _label("", Vector2(24, 660), 18, font)
	hint_label.modulate = Color(1, 1, 1, 0.8)
	overlay = ColorRect.new()
	overlay.color = Color(0, 0, 0, 0.65)
	overlay.position = Vector2(0, 0)
	overlay.size = Vector2(1280, 720)
	overlay.visible = false
	add_child(overlay)
	overlay_title = _label("", Vector2(0, 250), 44, font)
	overlay_title.size = Vector2(1280, 60)
	overlay_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	overlay_detail = _label("", Vector2(0, 340), 24, font)
	overlay_detail.size = Vector2(1280, 200)
	overlay_detail.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	overlay_title.visible = false
	overlay_detail.visible = false

func _label(text: String, pos: Vector2, size: int, font: Font) -> Label:
	var l := Label.new()
	l.text = text
	l.position = pos
	l.add_theme_font_size_override("font_size", size)
	l.add_theme_font_override("font", font)
	add_child(l)
	return l

func set_level(index: int, count: int, level_name: String, hint: String) -> void:
	level_label.text = "%s  (%d/%d)" % [level_name, index + 1, count]
	hint_label.text = hint

func set_packages(collected: int, total: int) -> void:
	package_label.text = "包裹 %d / %d" % [collected, total]

func set_time(t: float) -> void:
	time_label.text = "用时 %.1f 秒" % t

func show_hint(text: String) -> void:
	hint_label.text = text

func hide_overlay() -> void:
	overlay.visible = false
	overlay_title.visible = false
	overlay_detail.visible = false

func show_level_complete(index: int, t: float, best: float) -> void:
	overlay.visible = true
	overlay_title.visible = true
	overlay_detail.visible = true
	overlay_title.text = "第 %d 关完成！" % (index + 1)
	overlay_detail.text = "用时 %.1f 秒   最佳 %.1f 秒\n\n按 Enter 进入下一关" % [t, best]

func show_game_complete(total: float) -> void:
	overlay.visible = true
	overlay_title.visible = true
	overlay_detail.visible = true
	overlay_title.text = "全部 5 关完成！月面快递已送达"
	overlay_detail.text = "总用时 %.1f 秒\n\n按 Enter 重新开始" % total

extends RefCounted
## 关卡数据：5 关，每关含平台、移动平台、包裹与出口。
## platforms: [x, y(顶边), 宽, 高]（左上角坐标）
## movers:    pos / to 为平台中心点坐标，size 为 [宽, 高]
## packages / exit / start: 坐标（中心点）

const LEVELS: Array = [
	{
		"name": "第 1 关 · 静海着陆",
		"hint": "方向键移动，空格跳跃；空中再按一次空格 = 二段跳",
		"start": Vector2(80, 580),
		"platforms": [
			[0, 620, 620, 60],
			[760, 620, 520, 60],
			[300, 540, 120, 20],
		],
		"movers": [],
		"packages": [Vector2(360, 500), Vector2(1000, 580)],
		"exit": Vector2(1200, 580),
	},
	{
		"name": "第 2 关 · 环形山跳台",
		"hint": "高台需要二段跳；移动平台可以载你过坑",
		"start": Vector2(80, 580),
		"platforms": [
			[0, 620, 420, 60],
			[420, 510, 160, 20],
			[580, 620, 320, 60],
			[1240, 620, 460, 60],
		],
		"movers": [
			{"pos": Vector2(1020, 570), "to": Vector2(1180, 570), "size": Vector2(120, 20), "speed": 70.0},
		],
		"packages": [Vector2(500, 470), Vector2(1100, 520), Vector2(1400, 580)],
		"exit": Vector2(1600, 580),
	},
	{
		"name": "第 3 关 · 升降电梯",
		"hint": "站上竖直移动平台，等它把你送到高处",
		"start": Vector2(80, 580),
		"platforms": [
			[0, 620, 400, 60],
			[640, 380, 200, 20],
			[1040, 620, 400, 60],
		],
		"movers": [
			{"pos": Vector2(480, 570), "to": Vector2(480, 390), "size": Vector2(120, 20), "speed": 80.0},
			{"pos": Vector2(900, 390), "to": Vector2(900, 570), "size": Vector2(120, 20), "speed": 80.0},
		],
		"packages": [Vector2(700, 340), Vector2(1100, 580), Vector2(1300, 580)],
		"exit": Vector2(1350, 580),
	},
	{
		"name": "第 4 关 · 陨石坑迷宫",
		"hint": "横竖移动平台交替，看准时机再起跳",
		"start": Vector2(80, 580),
		"platforms": [
			[0, 620, 300, 60],
			[380, 540, 120, 20],
			[820, 460, 140, 20],
			[1120, 620, 300, 60],
			[1700, 500, 120, 20],
			[1840, 620, 400, 60],
		],
		"movers": [
			{"pos": Vector2(620, 510), "to": Vector2(760, 510), "size": Vector2(110, 20), "speed": 90.0},
			{"pos": Vector2(1000, 470), "to": Vector2(1000, 570), "size": Vector2(110, 20), "speed": 70.0},
			{"pos": Vector2(1540, 570), "to": Vector2(1640, 570), "size": Vector2(110, 20), "speed": 100.0},
		],
		"packages": [Vector2(440, 500), Vector2(890, 420), Vector2(1200, 580), Vector2(1760, 460), Vector2(2000, 580)],
		"exit": Vector2(2150, 580),
	},
	{
		"name": "第 5 关 · 月面终点站",
		"hint": "最后一程：6 个包裹全部收集后，把快递送到终点舱",
		"start": Vector2(80, 580),
		"platforms": [
			[0, 620, 360, 60],
			[660, 500, 140, 20],
			[960, 380, 160, 20],
			[1420, 440, 140, 20],
			[1560, 620, 300, 60],
			[2160, 620, 500, 60],
		],
		"movers": [
			{"pos": Vector2(500, 570), "to": Vector2(600, 570), "size": Vector2(110, 20), "speed": 100.0},
			{"pos": Vector2(840, 490), "to": Vector2(840, 390), "size": Vector2(110, 20), "speed": 80.0},
			{"pos": Vector2(1260, 390), "to": Vector2(1360, 390), "size": Vector2(110, 20), "speed": 110.0},
			{"pos": Vector2(2000, 570), "to": Vector2(2100, 570), "size": Vector2(110, 20), "speed": 120.0},
		],
		"packages": [
			Vector2(700, 460), Vector2(1020, 340), Vector2(1480, 400),
			Vector2(1650, 580), Vector2(2300, 580), Vector2(2500, 580),
		],
		"exit": Vector2(2560, 580),
	},
]

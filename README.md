# 月面快递员 · 完整交付包（ClawHunt 14963）

Godot 4.3 平台跳跃游戏题：原始需求 + 起始工程 + 运行环境 + 参考成品 + 可执行测试 + Agent 试玩 rubric。

## 目录

```
deliverable/
├─ README.md                 本文件
├─ agent_play_rubric.md      Agent 试玩方案与评分 rubric
├─ SOURCES.md                工程与素材来源及授权
├─ design_log.md             设计改版记录 · AI 开发轨迹 · 试玩反馈
├─ problem/
│  ├─ 01_原始需求.md          三轮需求演进 + 验收标准
│  ├─ 02_起始工程/            最小 Godot 工程（地面 + 单跳玩家）
│  └─ 03_运行环境.md          Godot 4.3-stable，可复现
├─ solution/                 参考成品（Godot 4.3 工程）
│  ├─ project.godot
│  ├─ scenes/main.tscn
│  ├─ scripts/  levels.gd · player.gd · moving_platform.gd · package.gd
│  │            exit_zone.gd · game.gd · hud.gd
│  ├─ tests/    test_jump.gd · test_platform.gd · test_collect.gd · test_level.gd
│  ├─ addons/gut/            GUT 9.3.0（MIT）
│  └─ screenshots/           7 张实机截图
└─ logs/
   └─ gut_tests.log           GUT 实测输出（21/21 通过）
```

## 快速开始

```bash
# 运行参考成品
godot --path solution

# 跑可执行测试（4 个脚本 / 21 个测试 / 70 个断言）
godot --headless --path solution -s addons/gut/gut_cmdln.gd -gdir=res://tests -gexit

# 运行起始工程
godot --path problem/02_起始工程
```

## 需求 → 验收对照表

| 原始需求（v1–v3） | 验收达标条件 | 对应测试 | 证据 |
|---|---|---|---|
| v1 左右移动、重力、落地 | 玩家受重力下落并落到地面；落地后 `is_on_floor()` 为真 | `test_jump.gd: test_landing_resets_jumps`、`test_double_jump_then_land_resets` | `01_level1_start.png` |
| v1 单段跳 | 第一次跳跃速度 = JUMP_VELOCITY（-420） | `test_jump.gd: test_first_jump_uses_full_jump_velocity` | GUT 日志 |
| v2 二段跳 | 空中可再跳一次，第二跳更矮；最多两次；落地重置 | `test_jump.gd: test_double_jump_is_lower_than_first`、`test_no_third_jump`、`test_landing_resets_jumps` | GUT 日志 |
| v2 移动平台往返 | 平台在起点/终点间往返，到端点反向；竖直平台会上升 | `test_platform.gd: test_platform_moves_toward_target`、`test_platform_reverses_at_end`、`test_vertical_platform_moves_up` | `03_level2_moving_platform.png`、`04_level3_elevator.png` |
| v2 平台载着玩家 | 玩家站在移动平台上随平台移动 | `test_platform.gd: test_player_rides_moving_platform` | GUT 日志 |
| v3 包裹收集 | 碰到即收集，计数 +1，包裹被移除 | `test_collect.gd: test_package_emits_collected_when_player_touches`、`test_collected_package_is_removed` | `02_level1_package_collected.png` |
| v3 未集齐不过关 | 走进出口但包裹未齐 → 仍 playing，HUD 提示 | `test_level.gd: test_exit_blocked_when_packages_missing` | GUT 日志 |
| v3 集齐过关 | 集齐后进终点舱 → level_complete | `test_level.gd: test_level_completes_when_all_packages_collected` | `07_level_complete.png` |
| v3 5 关与流程 | 5 关数据齐全；过关后 Enter 进入下一关；5 关后通关 | `test_level.gd: test_five_levels_defined`、`test_every_level_has_required_fields`、`test_levels_with_moving_platforms`、`test_game_loads_first_level`、`test_next_level_advances_and_finishes_game` | GUT 日志 |
| v3 计时与最佳 | 每关计时从 0 起；过关记录用时与最佳 | `test_level.gd: test_timer_runs_while_playing` | `07_level_complete.png` |
| 验收 2 可运行可玩 | 启动无报错；5 关可玩 | 全部 21 个测试 + 7 张实机截图 | `logs/gut_tests.log` |
| 验收 3 验收材料 | 可执行测试 + Agent 试玩 rubric 两种都有 | `solution/tests/` + `agent_play_rubric.md` | — |
| 验收 5 来源授权 | 引擎/测试框架 MIT；代码素材原创并授权 AI 训练评测 | `SOURCES.md` | — |

## 实测记录

- 环境：Windows 10 Pro 19045，Godot 4.3-stable（`4.3.stable.official.77dcf97d8`），GL Compatibility。
- `godot --headless --path solution --import` → 退出码 0。
- `godot --headless --path solution -s addons/gut/gut_cmdln.gd -gdir=res://tests -gexit`
  → `Scripts 4 / Tests 21 / Passing 21 / Asserts 70 / Time 5.3s`，`All tests passed!`（见 `logs/gut_tests.log`）。
- `godot --path solution -- --shots` → 生成 7 张截图（`solution/screenshots/`）。
- `godot --headless --path problem/02_起始工程 --import` 与 `--quit-after 90` → 退出码 0。

## 备注

- 订单写的「Godot 4.3.2」对应 4.3 稳定版（4.3 线只有 4.3-stable 一个正式版）。
- `solution/.godot/` 是 Godot 缓存，打包时已排除；首次打开会自动重建。

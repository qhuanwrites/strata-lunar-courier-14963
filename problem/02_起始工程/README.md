# 起始工程（Godot 4.3）

最小可运行骨架：一块地面 + 一个能左右走、单段跳的玩家。

## 运行

```bash
godot --path problem/02_起始工程
```

## 已有

- `project.godot`：1280×720，GL Compatibility
- `scenes/main.tscn` → `scripts/main.gd`：生成地面与玩家
- `scripts/player.gd`：左右移动、重力、单段跳

## 待完成（见 problem/01_原始需求.md）

- [ ] 二段跳（空中再跳一次，高度低于第一跳；落地重置）
- [ ] 移动平台（往返移动，能载着玩家走）
- [ ] 包裹收集（碰到即收集，全部收集才能过关）
- [ ] 计时（每关计时、最佳时间）
- [ ] 5 个关卡与过关流程

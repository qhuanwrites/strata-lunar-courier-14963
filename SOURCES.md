# 来源与授权说明

## 第三方

| 组件 | 版本 | 来源 | 授权 |
|---|---|---|---|
| Godot Engine | 4.3-stable（`4.3.stable.official.77dcf97d8`） | https://godotengine.org · https://github.com/godotengine/godot | MIT |
| GUT（Godot Unit Test） | 9.3.0（`solution/addons/gut/`） | https://github.com/bitwes/Gut | MIT（见 `addons/gut/LICENSE.md`） |

## 原创

| 内容 | 位置 | 说明 |
|---|---|---|
| 游戏代码 | `solution/scripts/`、`solution/scenes/`、`solution/tests/` | 本单原创（Strata 编写） |
| 起始工程 | `problem/02_起始工程/` | 本单原创 |
| 关卡数据（5 关） | `solution/scripts/levels.gd` | 原创 |
| 画面素材 | 全部由代码绘制（`ColorRect` / `draw_circle` / `draw_line` / `draw_rect`），无外部图片、无音频文件 | 原创 |
| 字体 | Godot `SystemFont` 调用系统自带字体（微软雅黑 / 等线 / Arial 等），未随包分发 | 系统字体 |
| 文档 | `problem/`、`README.md`、`agent_play_rubric.md` | 原创 |

## 授权声明

- 本单交付的原创代码、关卡数据、画面素材与文档：**MIT（代码）+ CC BY 4.0（素材与文档）**。
- 授权范围覆盖 **AI 模型训练与评测**，并允许 **改写、二次加工、再分发**。
- 不含任何个人数据、抓取数据或第三方版权素材。
- 第三方组件（Godot、GUT）按其 MIT 许可使用，许可文本见各自仓库。

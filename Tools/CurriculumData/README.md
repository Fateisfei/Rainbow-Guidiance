# 教材数据（人教版小学数学 1-6 年级）

这里放的是 `RainbowGuardians/Models/CurriculumData.swift` 的上游数据与生成脚本，
教材出处为 [Fateisfei/ChinaTextbook](https://github.com/Fateisfei/ChinaTextbook)（小学/数学/人教版）。

## 文件说明

| 文件 | 内容 |
| --- | --- |
| `g1.json` / `g2.json` / `g34.json` / `g56.json` | 单元清单，一行一个单元，10 列：学段建议、年级、册、册内序号、单元名、核心知识点、认知难度 1-5、难度层级、典型题型、关卡化建议 |
| `q1.json` … `q6.json` | 题目库，一行一道题，7 元组：年级、册(1/2)、册内单元序号、题干、选项、正确答案下标、可视化描述 |
| `gen_curriculum.py` | 把上面两类 JSON 合成 Swift 源文件 |

合计 108 个单元、324 道题（每单元 3 题）。

## 重新生成

```bash
python3 Tools/CurriculumData/gen_curriculum.py RainbowGuardians/Models/CurriculumData.swift
```

脚本有几条固定规则，改数据时必须遵守，否则会被 `CurriculumCatalogTests` 拦下：

- 每个 `(年级, 册)` 的题目按「每 3 条一个单元」顺序排列，单元顺序必须与单元清单一致；
- 脚本会按文件顺序给单元重新编号 `g{年级}v{册}u{序号}`，题目 id 为 `g{..}u{n}-q{1..3}`；
- `answerIndex` 从 0 开始，选项不得重复；
- 一年级上册 8 个单元挂到原生幼儿引擎（`tapCount` / `visualAdd` / `visualSubtract` / `spatialPlace` / `solidShape` / `clockRead`），其余单元默认 `.quiz`；
- 题组关每次进关会从单元题池里抽 3 题并打乱选项（`QuizQuestion.shuffled()`），所以 `answerIndex` 手写成第一个不影响玩家体验；但同一单元的 3 题不要写成同一道题的三种说法。

## 手写题时注意

- 题干里出现的算式要能口算口读，不要依赖图形（语音会整句朗读）；
- 选项保持 3 个（`QuizStageView` 用 2×2 网格，最多 4 个）；
- 干扰项用常见错误（进位漏加、单位混淆、方向反了），别用随机数凑数。

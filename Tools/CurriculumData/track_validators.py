"""Track-specific JSON schema validators and Swift code emitters."""

from __future__ import annotations

from collections import OrderedDict
import os
from typing import Any

from codegen_core import (
    ValidationContext,
    load_json,
    require_bool,
    require_dict,
    require_enum,
    require_int,
    require_list,
    require_str,
    require_unique,
    swift_str,
)

ISLANDS = (
    "shapeMagicCamp",
    "rainbowCountPark",
    "superAddStation",
    "monsterSubValley",
    "rainbowCastle20",
)

GUARDIANS = (
    "redFlame",
    "orangeMonkey",
    "yellowChick",
    "greenLamb",
    "cyanWolf",
    "bluePony",
    "pinkBunny",
)

TEMPLATES = (
    "shapeMatch",
    "tapCount",
    "visualAdd",
    "visualSubtract",
    "patternBuild",
    "spatialPlace",
    "clockRead",
    "solidShape",
    "quiz",
)

ITEM_KINDS = (
    "gem",
    "apple",
    "star",
    "duck",
    "strawberry",
    "candy",
    "butterfly",
    "leaf",
    "balloon",
    "cookie",
    "bubble",
    "block",
)

SHAPES = (
    "circle",
    "square",
    "triangle",
    "star",
    "heart",
    "rectangle",
    "diamond",
)

SPATIAL_RELATIONS = ("above", "below", "left", "right")
SPATIAL_ANCHORS = ("tree", "table", "box", "shelf")
SOLID_SHAPES = ("cube", "cuboid", "cylinder", "sphere")
AGE_GROUPS = ("oneToThree", "fourToSix", "sixToTwelve", "twelvePlus")
CHINESE_KINDS = ("pinyin", "character", "writing")
VISUAL_LAYOUTS = ("stack", "scattered", "queue")

GRADE_MAP = {"一": 1, "二": 2, "三": 3, "四": 4, "五": 5, "六": 6}

TODDLER_TEMPLATE = {
    "g1v1u1": "tapCount",
    "g1v1u2": "spatialPlace",
    "g1v1u3": "visualAdd",
    "g1v1u4": "solidShape",
    "g1v1u5": "tapCount",
    "g1v1u6": "tapCount",
    "g1v1u7": "clockRead",
    "g1v1u8": "visualAdd",
}


# ---------------------------------------------------------------------------
# 1. Primary 6-12 Math Track (g*.json + q*.json)
# ---------------------------------------------------------------------------

def _validate_quiz_visual(ctx: ValidationContext, visual: Any) -> None:
    obj = require_dict(ctx, visual, allowed_keys=("layout", "rows"))
    require_enum(ctx, obj.get("layout"), VISUAL_LAYOUTS)
    rows = require_list(ctx, obj.get("rows"), min_len=1)
    for idx, row in enumerate(rows):
        with ctx.push(f".rows[{idx}]"):
            r = require_dict(
                ctx,
                row,
                allowed_keys=("caption", "items", "symbol", "count", "numbered", "highlight"),
            )
            if "caption" in r and r["caption"] is not None:
                require_str(ctx, r["caption"], non_empty=False)
            if "items" in r and r["items"] is not None:
                items = require_list(ctx, r["items"], min_len=1)
                for j, item in enumerate(items):
                    with ctx.push(f".items[{j}]"):
                        require_str(ctx, item, non_empty=True)
            else:
                if "symbol" not in r or "count" not in r:
                    ctx.fail("缺少 items 时必须同时提供 symbol 和 count")
                require_str(ctx, r["symbol"], non_empty=True)
                require_int(ctx, r["count"], min_val=1, max_val=50)
                items = [r["symbol"]] * r["count"]
            if "numbered" in r and r["numbered"] is not None:
                require_bool(ctx, r["numbered"])
            if "highlight" in r and r["highlight"] is not None:
                hl = require_list(ctx, r["highlight"], min_len=0)
                for k, h in enumerate(hl):
                    with ctx.push(f".highlight[{k}]"):
                        require_int(ctx, h, min_val=1, max_val=len(items))


def _blocks_for(ctx: ValidationContext, g: int, v: int, us: list[Any], questions: list[Any]) -> list[list[Any]]:
    rows = [r for r in questions if r[0] == g and r[1] == v]
    by_index: OrderedDict[int, list[Any]] = OrderedDict()
    for r in rows:
        by_index.setdefault(r[2], []).append(r)
    if (
        sorted(by_index.keys()) == list(range(1, len(us) + 1))
        and all(len(by_index[i]) >= 3 for i in range(1, len(us) + 1))
    ):
        return [by_index[i] for i in range(1, len(us) + 1)]
    blocks = [rows[i:i + 3] for i in range(0, len(rows), 3)]
    if (g, v) == (5, 2) and len(blocks) >= 10:
        blocks[-2], blocks[-1] = blocks[-1], blocks[-2]
    if len(blocks) != len(us):
        ctx.fail(f"{g}年级第{v}册 题目切块数 ({len(blocks)}) 与单元数 ({len(us)}) 不一致")
    return blocks


def load_primary_curriculum(base_dir: str) -> tuple[list[tuple[Any, ...]], list[tuple[Any, ...]]]:
    units: list[Any] = []
    for fname in ("g1.json", "g2.json", "g34.json", "g56.json"):
        ctx = ValidationContext(fname)
        data = require_list(ctx, load_json(os.path.join(base_dir, fname)), min_len=1)
        for idx, row in enumerate(data):
            with ctx.push(f"[{idx}]"):
                r = require_list(ctx, row, min_len=10)
                grade_str = require_str(ctx, r[1])
                if not grade_str or grade_str[0] not in GRADE_MAP:
                    ctx.fail(f"未知年级 '{grade_str}'")
                vol_str = require_enum(ctx, r[2], ("上册", "下册"))
                _ = vol_str
                require_str(ctx, r[4])  # title
                require_str(ctx, r[5])  # knowledgePoints
                require_int(ctx, int(r[6]), min_val=1, max_val=5)
                units.append(r)

    questions: list[Any] = []
    for fname in ("q1.json", "q2.json", "q3.json", "q4.json", "q5.json", "q6.json"):
        ctx = ValidationContext(fname)
        data = require_list(ctx, load_json(os.path.join(base_dir, fname)), min_len=1)
        for idx, row in enumerate(data):
            with ctx.push(f"[{idx}]"):
                r = require_list(ctx, row, min_len=7)
                require_int(ctx, r[0], min_val=1, max_val=6)
                require_int(ctx, r[1], min_val=1, max_val=2)
                require_int(ctx, r[2], min_val=1, max_val=20)
                require_str(ctx, r[3])  # stem
                opts = require_list(ctx, r[4], min_len=3)
                opt_strs = []
                for oi, opt in enumerate(opts):
                    with ctx.push(f".options[{oi}]"):
                        opt_strs.append(require_str(ctx, opt))
                require_unique(ctx, opt_strs, label="选项")
                require_int(ctx, int(r[5]), min_val=0, max_val=len(opts) - 1)
                require_str(ctx, r[6])  # visualNote
                if len(r) > 7 and r[7] is not None:
                    with ctx.push(".visual"):
                        _validate_quiz_visual(ctx, r[7])
                questions.append(r)

    # 五下第 9、10 单元（折线统计图 / 找次品）在原稿里单元序号写反了，先按教材顺序纠正
    for row in questions:
        if row[0] == 5 and row[1] == 2 and row[2] in (9, 10):
            row[2] = 11 - row[2]

    unit_lookup: OrderedDict[tuple[int, int], list[Any]] = OrderedDict()
    for u in units:
        g = GRADE_MAP[u[1][0]]
        v = 1 if u[2] == "上册" else 2
        unit_lookup.setdefault((g, v), []).append(u)

    subjects: list[tuple[Any, ...]] = []
    qrows: list[tuple[Any, ...]] = []
    align_ctx = ValidationContext("primary_alignment")
    for (g, v), us in unit_lookup.items():
        blocks = _blocks_for(align_ctx, g, v, us, questions)
        for i, (u, block) in enumerate(zip(us, blocks), start=1):
            if len(block) < 3:
                align_ctx.fail(f"g{g}v{v}u{i} 题目数 ({len(block)}) 少于 3")
            uid = f"g{g}v{v}u{i}"
            diff = int(u[6])
            subjects.append((g, v, i, u[4], u[5], diff, uid, len(block)))
            for n, row in enumerate(block, start=1):
                qrows.append((
                    f"{uid}-q{n}",
                    uid,
                    row[3],
                    row[4],
                    int(row[5]),
                    row[6],
                    diff,
                    row[7] if len(row) > 7 else None,
                ))

    if len(qrows) != len(questions):
        align_ctx.fail(f"归并题目数 ({len(qrows)}) 与总题目数 ({len(questions)}) 不一致")

    return subjects, qrows


def _visual_literal(v: dict[str, Any]) -> str:
    parts = []
    for row in v["rows"]:
        items = row.get("items")
        if items is None:
            items = [row["symbol"]] * int(row["count"])
        args = []
        if row.get("caption"):
            args.append(f"caption: {swift_str(row['caption'])}")
        args.append("items: [%s]" % ", ".join(swift_str(i) for i in items))
        if row.get("numbered"):
            args.append("numbered: true")
        if row.get("highlight"):
            args.append("highlight: [%s]" % ", ".join(str(h) for h in row["highlight"]))
        parts.append("QuizVisual.Row(%s)" % ", ".join(args))
    return "QuizVisual(layout: .%s, rows: [%s])" % (v["layout"], ", ".join(parts))


def emit_primary_curriculum(subjects: list[tuple[Any, ...]], qrows: list[tuple[Any, ...]]) -> list[str]:
    out = [
        "    /// 108 个人教版小学数学单元，按年级与册顺序排列。",
        "    public static let units: [CurriculumUnit] = [",
    ]
    for (g, v, i, title, kp, diff, uid, qcount) in subjects:
        tmpl = TODDLER_TEMPLATE.get(uid, "quiz")
        band = ["l1", "l2", "l3", "l4", "l5"][diff - 1]
        out.append("        CurriculumUnit(")
        out.append(f"            id: {swift_str(uid)}, grade: {g}, volume: {v}, position: {i},")
        out.append(f"            title: {swift_str(title)},")
        out.append(f"            knowledgePoints: {swift_str(kp)},")
        out.append(f"            difficulty: {diff}, band: .{band}, template: .{tmpl},")
        qids = ", ".join(swift_str(f"{uid}-q{n}") for n in range(1, qcount + 1))
        out.append(f"            questionIDs: [{qids}]")
        out.append("        ),")
    out.append("    ]")
    out.append("")
    out.append("    /// 每个单元的题目（一年级上册 6 道，其余 3 道）：题干、选项、答案、可视化描述、配图。")
    out.append("    public static let questions: [QuizQuestion] = [")
    for (qid, uid, stem, opts, ans, vis, diff, visual) in qrows:
        opt_lit = ", ".join(swift_str(o) for o in opts)
        tail = f", visual: {_visual_literal(visual)}" if visual else ""
        out.append(
            f"        QuizQuestion(id: {swift_str(qid)}, unitID: {swift_str(uid)}, "
            f"stem: {swift_str(stem)}, options: [{opt_lit}], answerIndex: {ans}, "
            f"visualNote: {swift_str(vis)}, difficulty: {diff}{tail}),"
        )
    out.append("    ]")
    return out


# ---------------------------------------------------------------------------
# 2. Early 1-3 Math Track (early_levels.json)
# ---------------------------------------------------------------------------

EARLY_ALLOWED_KEYS = (
    "id",
    "island",
    "guardian",
    "template",
    "itemKind",
    "voicePrompt",
    "spokenPrompt",
    "celebrationVoice",
    "targetShapes",
    "distractorShapes",
    "patternSequence",
    "missingPatternIndex",
    "targetCount",
    "leftOperand",
    "rightOperand",
    "answerOptions",
    "roundCount",
    "showsOptionNumberBadge",
    "trayExtraKinds",
    "trayExtraCount",
)


def _validate_spoken_prompt(ctx: ValidationContext, sp: Any, item_kind: str, left: int, right: int, template: str) -> dict[str, Any]:
    obj = require_dict(ctx, sp, allowed_keys=("kind", "item", "left", "right"))
    kind = require_enum(ctx, obj.get("kind"), ("counting", "addition", "subtraction"))
    item = require_enum(ctx, obj.get("item"), ITEM_KINDS)
    if item != item_kind:
        ctx.fail(f"spokenPrompt.item ({item}) 与关卡 itemKind ({item_kind}) 不一致")
    if kind == "counting":
        if template not in ("tapCount",):
            ctx.fail(f"counting 语音不能用于 {template} 模板")
        return {"kind": kind, "item": item}
    sp_left = require_int(ctx, obj.get("left"), min_val=0, max_val=20)
    sp_right = require_int(ctx, obj.get("right"), min_val=0, max_val=20)
    if sp_left != left or sp_right != right:
        ctx.fail(f"spokenPrompt 操作数 ({sp_left}, {sp_right}) 与关卡 ({left}, {right}) 不一致")
    return {"kind": kind, "item": item, "left": sp_left, "right": sp_right}


def load_early_levels(base_dir: str) -> list[dict[str, Any]]:
    fname = "early_levels.json"
    ctx = ValidationContext(fname)
    raw = require_list(ctx, load_json(os.path.join(base_dir, fname)), min_len=1)
    levels: list[dict[str, Any]] = []
    ids: list[int] = []

    for idx, entry in enumerate(raw):
        with ctx.push(f"[{idx}]"):
            lvl = require_dict(ctx, entry, allowed_keys=EARLY_ALLOWED_KEYS)
            lid = require_int(ctx, lvl.get("id"), min_val=1, max_val=30)
            ids.append(lid)
            require_enum(ctx, lvl.get("island"), ISLANDS)
            require_enum(ctx, lvl.get("guardian"), GUARDIANS)
            tmpl = require_enum(ctx, lvl.get("template"), ("shapeMatch", "tapCount", "visualAdd", "visualSubtract", "patternBuild"))
            item_kind = require_enum(ctx, lvl.get("itemKind"), ITEM_KINDS)

            has_vp = "voicePrompt" in lvl and lvl["voicePrompt"] is not None
            has_sp = "spokenPrompt" in lvl and lvl["spokenPrompt"] is not None
            if has_vp == has_sp:
                ctx.fail("必须二选一提供 voicePrompt 或 spokenPrompt")
            if has_vp:
                require_str(ctx, lvl["voicePrompt"])

            if "celebrationVoice" in lvl and lvl["celebrationVoice"] is not None:
                require_str(ctx, lvl["celebrationVoice"])

            left = lvl.get("leftOperand", 0)
            right = lvl.get("rightOperand", 0)

            if tmpl == "shapeMatch":
                targets = require_list(ctx, lvl.get("targetShapes"), min_len=1)
                for si, s in enumerate(targets):
                    with ctx.push(f".targetShapes[{si}]"):
                        require_enum(ctx, s, SHAPES)
                if "distractorShapes" in lvl and lvl["distractorShapes"] is not None:
                    distractors = require_list(ctx, lvl["distractorShapes"], min_len=0)
                    for si, s in enumerate(distractors):
                        with ctx.push(f".distractorShapes[{si}]"):
                            require_enum(ctx, s, SHAPES)
                require_int(ctx, lvl.get("targetCount"), min_val=1, max_val=10)
            elif tmpl == "tapCount":
                require_int(ctx, lvl.get("targetCount"), min_val=1, max_val=20)
            elif tmpl in ("visualAdd", "visualSubtract"):
                left = require_int(ctx, left, min_val=0, max_val=20)
                right = require_int(ctx, right, min_val=0, max_val=20)
                expected = left + right if tmpl == "visualAdd" else left - right
                if expected < 0:
                    ctx.fail(f"减法结果不能为负: {left} - {right}")
                opts = require_list(ctx, lvl.get("answerOptions"), min_len=3)
                opt_ints = []
                for oi, o in enumerate(opts):
                    with ctx.push(f".answerOptions[{oi}]"):
                        opt_ints.append(require_int(ctx, o, min_val=0, max_val=30))
                require_unique(ctx, opt_ints, label="answerOptions")
                if expected not in opt_ints:
                    ctx.fail(f"answerOptions {opt_ints} 未包含正确答案 {expected}")
                require_int(ctx, lvl.get("roundCount", 1), min_val=1, max_val=5)
                if "showsOptionNumberBadge" in lvl:
                    require_bool(ctx, lvl["showsOptionNumberBadge"])
            elif tmpl == "patternBuild":
                seq = require_list(ctx, lvl.get("patternSequence"), min_len=3)
                for si, s in enumerate(seq):
                    with ctx.push(f".patternSequence[{si}]"):
                        require_enum(ctx, s, SHAPES)
                require_int(ctx, lvl.get("missingPatternIndex"), min_val=0, max_val=len(seq) - 1)
                require_int(ctx, lvl.get("targetCount"), min_val=1, max_val=20)

            if "trayExtraKinds" in lvl and lvl["trayExtraKinds"] is not None:
                extras = require_list(ctx, lvl["trayExtraKinds"], min_len=0)
                for ei, ek in enumerate(extras):
                    with ctx.push(f".trayExtraKinds[{ei}]"):
                        require_enum(ctx, ek, ITEM_KINDS)
            if "trayExtraCount" in lvl and lvl["trayExtraCount"] is not None:
                require_int(ctx, lvl["trayExtraCount"], min_val=0, max_val=20)

            if has_sp:
                with ctx.push(".spokenPrompt"):
                    _validate_spoken_prompt(ctx, lvl["spokenPrompt"], item_kind, left, right, tmpl)

            levels.append(lvl)

    require_unique(ctx, ids, label="关卡 id")
    if ids != list(range(1, len(levels) + 1)):
        ctx.fail(f"1-3 岁关卡 id 必须从 1 开始连续递增，实际为 {ids}")
    return levels


def _spoken_prompt_literal(sp: dict[str, Any]) -> str:
    kind = sp["kind"]
    item = f".{sp['item']}"
    if kind == "counting":
        return f"SpokenPrompt.counting(item: {item})"
    return f"SpokenPrompt.{kind}(item: {item}, left: {sp['left']}, right: {sp['right']})"


def emit_early_levels(levels: list[dict[str, Any]]) -> list[str]:
    out = [
        "    /// 1–3 岁数学启蒙 30 关（由 Tools/CurriculumData/early_levels.json 生成）。",
        "    public static let earlyMathLevels: [LevelDefinition] = [",
    ]
    for lvl in levels:
        out.append("        LevelDefinition(")
        out.append(f"            id: {lvl['id']},")
        out.append(f"            island: .{lvl['island']},")
        out.append(f"            guardian: .{lvl['guardian']},")
        out.append(f"            template: .{lvl['template']},")
        out.append(f"            itemKind: .{lvl['itemKind']},")
        if "spokenPrompt" in lvl and lvl["spokenPrompt"] is not None:
            vp = _spoken_prompt_literal(lvl["spokenPrompt"])
        else:
            vp = swift_str(lvl["voicePrompt"])
        out.append(f"            voicePrompt: {vp},")

        optional_args: list[str] = []
        if "celebrationVoice" in lvl and lvl["celebrationVoice"] is not None:
            optional_args.append(f"celebrationVoice: {swift_str(lvl['celebrationVoice'])}")
        if "targetShapes" in lvl and lvl["targetShapes"] is not None:
            shapes = ", ".join(f".{s}" for s in lvl["targetShapes"])
            optional_args.append(f"targetShapes: [{shapes}]")
        if "distractorShapes" in lvl and lvl["distractorShapes"] is not None:
            shapes = ", ".join(f".{s}" for s in lvl["distractorShapes"])
            optional_args.append(f"distractorShapes: [{shapes}]")
        if "patternSequence" in lvl and lvl["patternSequence"] is not None:
            shapes = ", ".join(f".{s}" for s in lvl["patternSequence"])
            optional_args.append(f"patternSequence: [{shapes}]")
        if "missingPatternIndex" in lvl and lvl["missingPatternIndex"] is not None:
            optional_args.append(f"missingPatternIndex: {lvl['missingPatternIndex']}")
        if "targetCount" in lvl and lvl["targetCount"] is not None:
            optional_args.append(f"targetCount: {lvl['targetCount']}")
        if "leftOperand" in lvl and lvl["leftOperand"] is not None:
            optional_args.append(f"leftOperand: {lvl['leftOperand']}")
        if "rightOperand" in lvl and lvl["rightOperand"] is not None:
            optional_args.append(f"rightOperand: {lvl['rightOperand']}")
        if "answerOptions" in lvl and lvl["answerOptions"] is not None:
            opts = ", ".join(str(x) for x in lvl["answerOptions"])
            optional_args.append(f"answerOptions: [{opts}]")
        if "roundCount" in lvl and lvl["roundCount"] is not None:
            optional_args.append(f"roundCount: {lvl['roundCount']}")
        if "showsOptionNumberBadge" in lvl and lvl["showsOptionNumberBadge"] is not None:
            val = "true" if lvl["showsOptionNumberBadge"] else "false"
            optional_args.append(f"showsOptionNumberBadge: {val}")
        if "trayExtraKinds" in lvl and lvl["trayExtraKinds"] is not None:
            kinds = ", ".join(f".{k}" for k in lvl["trayExtraKinds"])
            optional_args.append(f"trayExtraKinds: [{kinds}]")
        if "trayExtraCount" in lvl and lvl["trayExtraCount"] is not None:
            optional_args.append(f"trayExtraCount: {lvl['trayExtraCount']}")

        for idx, arg in enumerate(optional_args):
            comma = "," if idx < len(optional_args) - 1 else ""
            out.append(f"            {arg}{comma}")
        out.append("        ),")
    out.append("    ]")
    return out


# ---------------------------------------------------------------------------
# 3. Toddler 4-6 Math Track (toddler_specs.json)
# ---------------------------------------------------------------------------

TODDLER_ALLOWED_KEYS = (
    "unitID",
    "template",
    "prompt",
    "itemKind",
    "targetCount",
    "left",
    "right",
    "options",
    "extras",
    "relation",
    "anchor",
    "clockTime",
    "clockChoices",
    "solidTarget",
    "solidChoices",
)


def _validate_clock(ctx: ValidationContext, value: Any) -> tuple[int, int]:
    obj = require_dict(ctx, value, allowed_keys=("hour", "minute"))
    h = require_int(ctx, obj.get("hour"), min_val=1, max_val=12)
    m = require_int(ctx, obj.get("minute"), min_val=0, max_val=59)
    return (h, m)


def load_toddler_specs(base_dir: str, valid_unit_ids: set[str]) -> list[dict[str, Any]]:
    fname = "toddler_specs.json"
    ctx = ValidationContext(fname)
    raw = require_list(ctx, load_json(os.path.join(base_dir, fname)), min_len=1)
    specs: list[dict[str, Any]] = []

    for idx, entry in enumerate(raw):
        with ctx.push(f"[{idx}]"):
            spec = require_dict(ctx, entry, allowed_keys=TODDLER_ALLOWED_KEYS)
            uid = require_str(ctx, spec.get("unitID"))
            if uid not in valid_unit_ids or not uid.startswith("g1v1u"):
                ctx.fail(f"4-6 岁 unitID '{uid}' 必须属于一年级上册 (g1v1u*)")
            tmpl = require_enum(
                ctx,
                spec.get("template"),
                ("tapCount", "spatialPlace", "visualAdd", "visualSubtract", "solidShape", "clockRead"),
            )
            require_str(ctx, spec.get("prompt"))

            if "itemKind" in spec and spec["itemKind"] is not None:
                require_enum(ctx, spec["itemKind"], ITEM_KINDS)

            if tmpl == "tapCount":
                require_int(ctx, spec.get("targetCount"), min_val=1, max_val=20)
                if "extras" in spec and spec["extras"] is not None:
                    require_int(ctx, spec["extras"], min_val=0, max_val=10)
            elif tmpl == "spatialPlace":
                require_enum(ctx, spec.get("relation"), SPATIAL_RELATIONS)
                require_enum(ctx, spec.get("anchor"), SPATIAL_ANCHORS)
            elif tmpl in ("visualAdd", "visualSubtract"):
                left = require_int(ctx, spec.get("left"), min_val=0, max_val=20)
                right = require_int(ctx, spec.get("right"), min_val=0, max_val=20)
                tc = require_int(ctx, spec.get("targetCount"), min_val=0, max_val=20)
                expected = left + right if tmpl == "visualAdd" else left - right
                if tc != expected:
                    ctx.fail(f"targetCount ({tc}) 与 {left} +/- {right} = {expected} 不一致")
                opts = require_list(ctx, spec.get("options"), min_len=3)
                opt_ints = []
                for oi, o in enumerate(opts):
                    with ctx.push(f".options[{oi}]"):
                        opt_ints.append(require_int(ctx, o, min_val=0, max_val=30))
                require_unique(ctx, opt_ints, label="options")
                if expected not in opt_ints:
                    ctx.fail(f"options {opt_ints} 未包含正确答案 {expected}")
            elif tmpl == "solidShape":
                target = require_enum(ctx, spec.get("solidTarget"), SOLID_SHAPES)
                choices = require_list(ctx, spec.get("solidChoices"), min_len=3)
                choice_strs = []
                for ci, c in enumerate(choices):
                    with ctx.push(f".solidChoices[{ci}]"):
                        choice_strs.append(require_enum(ctx, c, SOLID_SHAPES))
                require_unique(ctx, choice_strs, label="solidChoices")
                if target not in choice_strs:
                    ctx.fail(f"solidChoices {choice_strs} 未包含正确答案 {target}")
            elif tmpl == "clockRead":
                with ctx.push(".clockTime"):
                    ct = _validate_clock(ctx, spec.get("clockTime"))
                choices = require_list(ctx, spec.get("clockChoices"), min_len=3)
                choice_pairs = []
                for ci, c in enumerate(choices):
                    with ctx.push(f".clockChoices[{ci}]"):
                        choice_pairs.append(_validate_clock(ctx, c))
                require_unique(ctx, choice_pairs, label="clockChoices")
                if ct not in choice_pairs:
                    ctx.fail(f"clockChoices 未包含正确时刻 {ct}")

            specs.append(spec)

    return specs


def emit_toddler_specs(specs: list[dict[str, Any]]) -> list[str]:
    out = [
        "    /// 4–6 岁（一年级上册）关卡配置（由 Tools/CurriculumData/toddler_specs.json 生成）。",
        "    public struct ToddlerSpec: Sendable {",
        "        public let unitID: String",
        "        public let template: StageTemplate",
        "        public let prompt: String",
        "        public let itemKind: VisualItemKind",
        "        public let targetCount: Int",
        "        public let left: Int",
        "        public let right: Int",
        "        public let options: [Int]",
        "        public let extras: Int",
        "        public let relation: SpatialRelation?",
        "        public let anchor: SpatialAnchor",
        "        public let clockTime: ClockReading?",
        "        public let clockChoices: [ClockReading]",
        "        public let solidTarget: SolidShapeKind",
        "        public let solidChoices: [SolidShapeKind]",
        "",
        "        public init(",
        "            unitID: String,",
        "            template: StageTemplate,",
        "            prompt: String,",
        "            itemKind: VisualItemKind = .star,",
        "            targetCount: Int = 1,",
        "            left: Int = 0,",
        "            right: Int = 0,",
        "            options: [Int] = [],",
        "            extras: Int = 0,",
        "            relation: SpatialRelation? = nil,",
        "            anchor: SpatialAnchor = .tree,",
        "            clockTime: ClockReading? = nil,",
        "            clockChoices: [ClockReading] = [],",
        "            solidTarget: SolidShapeKind = .cube,",
        "            solidChoices: [SolidShapeKind] = []",
        "        ) {",
        "            self.unitID = unitID",
        "            self.template = template",
        "            self.prompt = prompt",
        "            self.itemKind = itemKind",
        "            self.targetCount = targetCount",
        "            self.left = left",
        "            self.right = right",
        "            self.options = options",
        "            self.extras = extras",
        "            self.relation = relation",
        "            self.anchor = anchor",
        "            self.clockTime = clockTime",
        "            self.clockChoices = clockChoices",
        "            self.solidTarget = solidTarget",
        "            self.solidChoices = solidChoices",
        "        }",
        "    }",
        "",
        "    /// 一年级上册 8 个单元 × 31 关。",
        "    public static let toddlerSpecs: [ToddlerSpec] = [",
    ]
    for s in specs:
        args = [
            f"unitID: {swift_str(s['unitID'])}",
            f"template: .{s['template']}",
            f"prompt: {swift_str(s['prompt'])}",
        ]
        if s.get("itemKind"):
            args.append(f"itemKind: .{s['itemKind']}")
        if "targetCount" in s and s["targetCount"] is not None:
            args.append(f"targetCount: {s['targetCount']}")
        if "left" in s and s["left"] is not None:
            args.append(f"left: {s['left']}")
        if "right" in s and s["right"] is not None:
            args.append(f"right: {s['right']}")
        if s.get("options"):
            opts = ", ".join(str(x) for x in s["options"])
            args.append(f"options: [{opts}]")
        if "extras" in s and s["extras"] is not None:
            args.append(f"extras: {s['extras']}")
        if s.get("relation"):
            args.append(f"relation: .{s['relation']}")
        if s.get("anchor"):
            args.append(f"anchor: .{s['anchor']}")
        if s.get("clockTime"):
            ct = s["clockTime"]
            args.append(f"clockTime: ClockReading(hour: {ct['hour']}, minute: {ct['minute']})")
        if s.get("clockChoices"):
            cc = ", ".join(
                f"ClockReading(hour: {c['hour']}, minute: {c['minute']})"
                for c in s["clockChoices"]
            )
            args.append(f"clockChoices: [{cc}]")
        if s.get("solidTarget"):
            args.append(f"solidTarget: .{s['solidTarget']}")
        if s.get("solidChoices"):
            sc = ", ".join(f".{c}" for c in s["solidChoices"])
            args.append(f"solidChoices: [{sc}]")
        out.append("        ToddlerSpec(" + ", ".join(args) + "),")
    out.append("    ]")
    return out


# ---------------------------------------------------------------------------
# 4. Chinese Track (chinese_lessons.json)
# ---------------------------------------------------------------------------

CHINESE_ALLOWED_KEYS = (
    "kind",
    "target",
    "spokenTarget",
    "options",
    "exampleWord",
    "exampleEmoji",
    "writingTip",
)


def load_chinese_lessons(base_dir: str) -> dict[str, list[dict[str, Any]]]:
    fname = "chinese_lessons.json"
    ctx = ValidationContext(fname)
    raw = require_dict(ctx, load_json(os.path.join(base_dir, fname)), allowed_keys=AGE_GROUPS)
    result: dict[str, list[dict[str, Any]]] = {}

    for band in AGE_GROUPS:
        if band not in raw:
            ctx.fail(f"缺少学段 key: {band}")
        with ctx.push(f".{band}"):
            lessons_raw = require_list(ctx, raw[band], min_len=0)
            band_lessons: list[dict[str, Any]] = []
            for idx, entry in enumerate(lessons_raw):
                with ctx.push(f"[{idx}]"):
                    item = require_dict(ctx, entry, allowed_keys=CHINESE_ALLOWED_KEYS)
                    kind = require_enum(ctx, item.get("kind"), CHINESE_KINDS)
                    target = require_str(ctx, item.get("target"))
                    require_str(ctx, item.get("exampleWord"))
                    require_str(ctx, item.get("exampleEmoji"))

                    if kind == "pinyin":
                        require_str(ctx, item.get("spokenTarget"))
                        opts = require_list(ctx, item.get("options"), min_len=2)
                        opt_strs = [require_str(ctx, o) for o in opts]
                        require_unique(ctx, opt_strs, label="options")
                        if target not in opt_strs:
                            ctx.fail(f"options {opt_strs} 未包含正确答案 '{target}'")
                    elif kind == "character":
                        opts = require_list(ctx, item.get("options"), min_len=2)
                        opt_strs = [require_str(ctx, o) for o in opts]
                        require_unique(ctx, opt_strs, label="options")
                        if target not in opt_strs:
                            ctx.fail(f"options {opt_strs} 未包含正确答案 '{target}'")
                    elif kind == "writing":
                        require_str(ctx, item.get("writingTip"))

                    band_lessons.append(item)

            if band != "twelvePlus" and len(band_lessons) != 18:
                ctx.fail(f"已开放学段 {band} 必须有 18 关，实际为 {len(band_lessons)}")
            result[band] = band_lessons

    return result


def emit_chinese_lessons(lessons_by_band: dict[str, list[dict[str, Any]]]) -> list[str]:
    out = [
        "    /// 语文启蒙分学段课程数据（由 Tools/CurriculumData/chinese_lessons.json 生成）。",
        "    public static let chineseLessons: [AgeGroup: [ChineseLesson]] = [",
    ]
    for band in AGE_GROUPS:
        items = lessons_by_band[band]
        if not items:
            out.append(f"        .{band}: [],")
            continue
        out.append(f"        .{band}: [")
        for item in items:
            kind = item["kind"]
            target = swift_str(item["target"])
            word = swift_str(item["exampleWord"])
            emoji = swift_str(item["exampleEmoji"])
            if kind == "pinyin":
                spoken = swift_str(item["spokenTarget"])
                opts = ", ".join(swift_str(o) for o in item["options"])
                ans = item["options"].index(item["target"])
                out.append(
                    f"            ChineseLesson(kind: .pinyin, target: {target}, spokenTarget: {spoken}, "
                    f"options: [{opts}], answerIndex: {ans}, exampleWord: {word}, exampleEmoji: {emoji}),"
                )
            elif kind == "character":
                opts = ", ".join(swift_str(o) for o in item["options"])
                ans = item["options"].index(item["target"])
                out.append(
                    f"            ChineseLesson(kind: .character, target: {target}, "
                    f"options: [{opts}], answerIndex: {ans}, exampleWord: {word}, exampleEmoji: {emoji}),"
                )
            else:
                tip = swift_str(item["writingTip"])
                out.append(
                    f"            ChineseLesson(kind: .writing, target: {target}, "
                    f"exampleWord: {word}, exampleEmoji: {emoji}, writingTip: {tip}),"
                )
        out.append("        ],")
    out.append("    ]")
    return out

import json, os, sys
from collections import OrderedDict, Counter

BASE = os.path.dirname(os.path.abspath(__file__))
OUT = sys.argv[1] if len(sys.argv) > 1 else os.path.join(BASE, "CurriculumData.swift")

G = {"一": 1, "二": 2, "三": 3, "四": 4, "五": 5, "六": 6}

units = []
for f in ["g1.json", "g2.json", "g34.json", "g56.json"]:
    units += json.load(open(os.path.join(BASE, f)))

questions = []
for f in ["q1.json", "q2.json", "q3.json", "q4.json", "q5.json", "q6.json"]:
    questions += json.load(open(os.path.join(BASE, f)))

# 五下第 9、10 单元（折线统计图 / 找次品）在原稿里单元序号写反了，先按教材顺序纠正
for row in questions:
    if row[0] == 5 and row[1] == 2 and row[2] in (9, 10):
        row[2] = 11 - row[2]

# 题目按 (年级, 册) 分组后切成单元。优先按行里的「册内单元序号」分组（支持每单元可变题数），
# 原始标注不可靠的册（如二下把两个单元并标成 1）退回「每 3 条一单元」的老办法。
def blocks_for(g, v, us):
    rows = [r for r in questions if r[0] == g and r[1] == v]
    by_index = OrderedDict()
    for r in rows:
        by_index.setdefault(r[2], []).append(r)
    if (sorted(by_index.keys()) == list(range(1, len(us) + 1))
            and all(len(by_index[i]) >= 3 for i in range(1, len(us) + 1))):
        return [by_index[i] for i in range(1, len(us) + 1)]
    blocks = [rows[i:i + 3] for i in range(0, len(rows), 3)]
    # 五下原来做题顺序把两个单元写反了，退回切块法时仍需换回教材顺序
    if (g, v) == (5, 2) and len(blocks) >= 10:
        blocks[-2], blocks[-1] = blocks[-1], blocks[-2]
    assert len(blocks) == len(us), ((g, v), len(blocks), len(us))
    return blocks

unit_lookup = {}
for u in units:
    g = G[u[1][0]]
    v = 1 if u[2] == "上册" else 2
    idx = len(unit_lookup.get((g, v), [])) + 1
    unit_lookup.setdefault((g, v), []).append(u)

subjects = []
qrows = []
for (g, v), us in unit_lookup.items():
    for i, (u, block) in enumerate(zip(us, blocks_for(g, v, us)), start=1):
        assert len(block) >= 3, ((g, v, i), len(block))
        uid = f"g{g}v{v}u{i}"
        subjects.append((g, v, i, u[4], u[5], int(u[6]), uid, len(block)))
        for n, row in enumerate(block, start=1):
            qrows.append((f"{uid}-q{n}", uid, row[3], row[4], int(row[5]), row[6],
                          int(u[6]), row[7] if len(row) > 7 else None))

assert len(qrows) == len(questions), (len(qrows), len(questions))

print("units", len(subjects), "questions", len(qrows))
print(Counter((s[0], s[1]) for s in subjects))

# 可玩模板映射（一年级上册 8 个单元各用对应引擎；其余单元走 quiz）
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

def esc(s):
    return s.replace("\\", "\\\\").replace("\"", "\\\"")


def visual_literal(v):
    """题库第 8 列的配图 JSON -> QuizVisual(..) 字面量。"""
    if not v:
        return "nil"
    parts = []
    for row in v["rows"]:
        items = row.get("items")
        if items is None:
            items = [row["symbol"]] * int(row["count"])
        args = []
        if row.get("caption"):
            args.append(f"caption: \"{esc(row['caption'])}\"")
        args.append("items: [%s]" % ", ".join("\"%s\"" % esc(i) for i in items))
        if row.get("numbered"):
            args.append("numbered: true")
        if row.get("highlight"):
            args.append("highlight: [%s]" % ", ".join(str(h) for h in row["highlight"]))
        parts.append("QuizVisual.Row(%s)" % ", ".join(args))
    return "QuizVisual(layout: .%s, rows: [%s])" % (v["layout"], ", ".join(parts))

out = []
out.append("import Foundation")
out.append("")
out.append("// MARK: - 教材单元与题目数据（由人教版 1-6 年级教材目录整理，勿手工改结构）")
out.append("")
out.append("public enum CurriculumData {")
out.append("")
out.append("    /// 108 个人教版小学数学单元，按年级与册顺序排列。")
out.append("    public static let units: [CurriculumUnit] = [")
for (g, v, i, title, kp, diff, uid, qcount) in subjects:
    tmpl = TODDLER_TEMPLATE.get(uid, "quiz")
    band = ["l1", "l2", "l3", "l4", "l5"][diff - 1]
    out.append("        CurriculumUnit(")
    out.append(f"            id: \"{uid}\", grade: {g}, volume: {v}, position: {i},")
    out.append(f"            title: \"{esc(title)}\",")
    out.append(f"            knowledgePoints: \"{esc(kp)}\",")
    out.append(f"            difficulty: {diff}, band: .{band}, template: .{tmpl},")
    out.append("            questionIDs: [%s]" % ", ".join('"%s-q%d"' % (uid, n) for n in range(1, qcount + 1)))
    out.append("        ),")
out.append("    ]")
out.append("")
out.append("    /// 每个单元的题目（一年级上册 6 道，其余 3 道）：题干、选项、答案、可视化描述、配图。")
out.append("    public static let questions: [QuizQuestion] = [")
for (qid, uid, stem, opts, ans, vis, diff, visual) in qrows:
    opt_lit = ", ".join(f"\"{esc(o)}\"" for o in opts)
    tail = f", visual: {visual_literal(visual)}" if visual else ""
    out.append(f"        QuizQuestion(id: \"{qid}\", unitID: \"{uid}\", stem: \"{esc(stem)}\", options: [{opt_lit}], answerIndex: {ans}, visualNote: \"{esc(vis)}\", difficulty: {diff}{tail}),")
out.append("    ]")
out.append("}")

open(OUT, "w").write("\n".join(out) + "\n")
print("wrote", OUT)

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

# 五下第 9、10 组（折线统计图 / 找次品）在原稿里顺序写反了，这里换回教材顺序
def fix_q5(rows):
    blocks = [rows[i:i+3] for i in range(0, len(rows), 3)]
    out = []
    for b in blocks:
        out.append(b)
    return out

# 按 (grade, volume) 分组，按文件内出现顺序每 3 条归一个单元，并重新编号
grouped = OrderedDict()
for row in questions:
    g, v = row[0], row[1]
    grouped.setdefault((g, v), []).append(row)

unit_lookup = {}
for u in units:
    g = G[u[1][0]]
    v = 1 if u[2] == "上册" else 2
    idx = len(unit_lookup.get((g, v), [])) + 1
    unit_lookup.setdefault((g, v), []).append(u)

subjects = []
qrows = []
for (g, v), rows in grouped.items():
    blocks = [rows[i:i+3] for i in range(0, len(rows), 3)]
    if (g, v) == (5, 2) and len(blocks) >= 10:
        blocks[-2], blocks[-1] = blocks[-1], blocks[-2]
    us = unit_lookup[(g, v)]
    assert len(blocks) == len(us), ((g, v), len(blocks), len(us))
    for i, (u, block) in enumerate(zip(us, blocks), start=1):
        uid = f"g{g}v{v}u{i}"
        subjects.append((g, v, i, u[4], u[5], int(u[6]), uid, len(block)))
        for n, row in enumerate(block, start=1):
            qrows.append((f"{uid}-q{n}", uid, row[3], row[4], int(row[5]), row[6], int(u[6])))

print("units", len(subjects), "questions", len(qrows))
print(Counter((s[0], s[1]) for s in subjects))

# 可玩模板映射（仅一年级上册 5 个可用现有引擎的单元；其余走 quiz）
TODDLER_TEMPLATE = {
    "g1v1u1": "tapCount",
    "g1v1u3": "visualAdd",
    "g1v1u5": "tapCount",
    "g1v1u6": "tapCount",
    "g1v1u8": "visualAdd",
}

def esc(s):
    return s.replace("\\", "\\\\").replace("\"", "\\\"")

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
out.append("    /// 每个单元 3 道具体题目：题干、选项、答案、可视化描述。")
out.append("    public static let questions: [QuizQuestion] = [")
for (qid, uid, stem, opts, ans, vis, diff) in qrows:
    opt_lit = ", ".join(f"\"{esc(o)}\"" for o in opts)
    out.append(f"        QuizQuestion(id: \"{qid}\", unitID: \"{uid}\", stem: \"{esc(stem)}\", options: [{opt_lit}], answerIndex: {ans}, visualNote: \"{esc(vis)}\", difficulty: {diff}),")
out.append("    ]")
out.append("}")

open(OUT, "w").write("\n".join(out) + "\n")
print("wrote", OUT)

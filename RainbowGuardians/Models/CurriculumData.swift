import Foundation

// MARK: - 统一课程数据（由 Tools/CurriculumData/gen_curriculum.py 生成，勿手工改结构）

public enum CurriculumData {

    /// 108 个人教版小学数学单元，按年级与册顺序排列。
    public static let units: [CurriculumUnit] = [
        CurriculumUnit(
            id: "g1v1u1", grade: 1, volume: 1, position: 1,
            title: "准备课",
            knowledgePoints: "数一数（1~10 点数、一一对应）；比多少（一一对应比较）",
            difficulty: 1, band: .l1, template: .tapCount,
            questionIDs: ["g1v1u1-q1", "g1v1u1-q2", "g1v1u1-q3", "g1v1u1-q4", "g1v1u1-q5", "g1v1u1-q6"]
        ),
        CurriculumUnit(
            id: "g1v1u2", grade: 1, volume: 1, position: 2,
            title: "位置",
            knowledgePoints: "上/下、前/后、左/右；用方位词描述物体位置",
            difficulty: 1, band: .l1, template: .spatialPlace,
            questionIDs: ["g1v1u2-q1", "g1v1u2-q2", "g1v1u2-q3", "g1v1u2-q4", "g1v1u2-q5", "g1v1u2-q6"]
        ),
        CurriculumUnit(
            id: "g1v1u3", grade: 1, volume: 1, position: 3,
            title: "5以内数的认识和加减法",
            knowledgePoints: "1~5 的认识与书写；加减法的含义；0 的认识",
            difficulty: 2, band: .l2, template: .visualAdd,
            questionIDs: ["g1v1u3-q1", "g1v1u3-q2", "g1v1u3-q3", "g1v1u3-q4", "g1v1u3-q5", "g1v1u3-q6"]
        ),
        CurriculumUnit(
            id: "g1v1u4", grade: 1, volume: 1, position: 4,
            title: "认识图形（一）",
            knowledgePoints: "长方体、正方体、圆柱、球；按形状分类",
            difficulty: 1, band: .l1, template: .solidShape,
            questionIDs: ["g1v1u4-q1", "g1v1u4-q2", "g1v1u4-q3", "g1v1u4-q4", "g1v1u4-q5", "g1v1u4-q6"]
        ),
        CurriculumUnit(
            id: "g1v1u5", grade: 1, volume: 1, position: 5,
            title: "6~10的认识和加减法",
            knowledgePoints: "6~10 的认识；10 以内加减法；连加连减",
            difficulty: 2, band: .l2, template: .tapCount,
            questionIDs: ["g1v1u5-q1", "g1v1u5-q2", "g1v1u5-q3", "g1v1u5-q4", "g1v1u5-q5", "g1v1u5-q6"]
        ),
        CurriculumUnit(
            id: "g1v1u6", grade: 1, volume: 1, position: 6,
            title: "11~20各数的认识",
            knowledgePoints: "数位（十位/个位）；11~20 读写；10 加几",
            difficulty: 2, band: .l2, template: .tapCount,
            questionIDs: ["g1v1u6-q1", "g1v1u6-q2", "g1v1u6-q3", "g1v1u6-q4", "g1v1u6-q5", "g1v1u6-q6"]
        ),
        CurriculumUnit(
            id: "g1v1u7", grade: 1, volume: 1, position: 7,
            title: "认识钟表",
            knowledgePoints: "认识整时；时针与分针",
            difficulty: 1, band: .l1, template: .clockRead,
            questionIDs: ["g1v1u7-q1", "g1v1u7-q2", "g1v1u7-q3", "g1v1u7-q4", "g1v1u7-q5", "g1v1u7-q6"]
        ),
        CurriculumUnit(
            id: "g1v1u8", grade: 1, volume: 1, position: 8,
            title: "20以内的进位加法",
            knowledgePoints: "凑十法；9、8、7、6 加几",
            difficulty: 3, band: .l3, template: .visualAdd,
            questionIDs: ["g1v1u8-q1", "g1v1u8-q2", "g1v1u8-q3", "g1v1u8-q4", "g1v1u8-q5", "g1v1u8-q6"]
        ),
        CurriculumUnit(
            id: "g1v1u9", grade: 1, volume: 1, position: 9,
            title: "数学乐园",
            knowledgePoints: "综合运用 1~20 的数与加减法",
            difficulty: 2, band: .l2, template: .quiz,
            questionIDs: ["g1v1u9-q1", "g1v1u9-q2", "g1v1u9-q3"]
        ),
        CurriculumUnit(
            id: "g1v2u1", grade: 1, volume: 2, position: 1,
            title: "认识图形（二）",
            knowledgePoints: "长方形、正方形、三角形、圆、平行四边形；图形拼组",
            difficulty: 1, band: .l1, template: .quiz,
            questionIDs: ["g1v2u1-q1", "g1v2u1-q2", "g1v2u1-q3"]
        ),
        CurriculumUnit(
            id: "g1v2u2", grade: 1, volume: 2, position: 2,
            title: "20以内的退位减法",
            knowledgePoints: "破十法；十几减 9、8、7、6…",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g1v2u2-q1", "g1v2u2-q2", "g1v2u2-q3"]
        ),
        CurriculumUnit(
            id: "g1v2u3", grade: 1, volume: 2, position: 3,
            title: "分类与整理",
            knowledgePoints: "按单一标准分类；简单统计表",
            difficulty: 2, band: .l2, template: .quiz,
            questionIDs: ["g1v2u3-q1", "g1v2u3-q2", "g1v2u3-q3"]
        ),
        CurriculumUnit(
            id: "g1v2u4", grade: 1, volume: 2, position: 4,
            title: "100以内数的认识",
            knowledgePoints: "数位；数的顺序与大小比较；整十数加减",
            difficulty: 2, band: .l2, template: .quiz,
            questionIDs: ["g1v2u4-q1", "g1v2u4-q2", "g1v2u4-q3"]
        ),
        CurriculumUnit(
            id: "g1v2u5", grade: 1, volume: 2, position: 5,
            title: "认识人民币",
            knowledgePoints: "元、角、分；单位换算；简单购物计算",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g1v2u5-q1", "g1v2u5-q2", "g1v2u5-q3"]
        ),
        CurriculumUnit(
            id: "g1v2u6", grade: 1, volume: 2, position: 6,
            title: "100以内的加法和减法（一）",
            knowledgePoints: "整十数加减；两位数加减一位数/整十（口算）",
            difficulty: 2, band: .l2, template: .quiz,
            questionIDs: ["g1v2u6-q1", "g1v2u6-q2", "g1v2u6-q3"]
        ),
        CurriculumUnit(
            id: "g1v2u7", grade: 1, volume: 2, position: 7,
            title: "找规律",
            knowledgePoints: "图形/数字的重复与递增规律；补全序列",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g1v2u7-q1", "g1v2u7-q2", "g1v2u7-q3"]
        ),
        CurriculumUnit(
            id: "g1v2u8", grade: 1, volume: 2, position: 8,
            title: "摆一摆，想一想",
            knowledgePoints: "用圆片摆数，体会数位与位值",
            difficulty: 2, band: .l2, template: .quiz,
            questionIDs: ["g1v2u8-q1", "g1v2u8-q2", "g1v2u8-q3"]
        ),
        CurriculumUnit(
            id: "g2v1u1", grade: 2, volume: 1, position: 1,
            title: "长度单位",
            knowledgePoints: "厘米与米；用尺子测量；线段",
            difficulty: 2, band: .l2, template: .quiz,
            questionIDs: ["g2v1u1-q1", "g2v1u1-q2", "g2v1u1-q3"]
        ),
        CurriculumUnit(
            id: "g2v1u2", grade: 2, volume: 1, position: 2,
            title: "100以内的加法和减法（二）",
            knowledgePoints: "笔算进位加、退位减；竖式书写",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g2v1u2-q1", "g2v1u2-q2", "g2v1u2-q3"]
        ),
        CurriculumUnit(
            id: "g2v1u3", grade: 2, volume: 1, position: 3,
            title: "角的初步认识",
            knowledgePoints: "角、顶点与边；直角、锐角、钝角",
            difficulty: 2, band: .l2, template: .quiz,
            questionIDs: ["g2v1u3-q1", "g2v1u3-q2", "g2v1u3-q3"]
        ),
        CurriculumUnit(
            id: "g2v1u4", grade: 2, volume: 1, position: 4,
            title: "表内乘法（一）",
            knowledgePoints: "乘法的意义（几个几）；2~6 的乘法口诀",
            difficulty: 2, band: .l2, template: .quiz,
            questionIDs: ["g2v1u4-q1", "g2v1u4-q2", "g2v1u4-q3"]
        ),
        CurriculumUnit(
            id: "g2v1u5", grade: 2, volume: 1, position: 5,
            title: "观察物体（一）",
            knowledgePoints: "从不同位置看到的形状不同",
            difficulty: 1, band: .l1, template: .quiz,
            questionIDs: ["g2v1u5-q1", "g2v1u5-q2", "g2v1u5-q3"]
        ),
        CurriculumUnit(
            id: "g2v1u6", grade: 2, volume: 1, position: 6,
            title: "表内乘法（二）",
            knowledgePoints: "7~9 的乘法口诀；乘加乘减",
            difficulty: 2, band: .l2, template: .quiz,
            questionIDs: ["g2v1u6-q1", "g2v1u6-q2", "g2v1u6-q3"]
        ),
        CurriculumUnit(
            id: "g2v1u7", grade: 2, volume: 1, position: 7,
            title: "认识时间",
            knowledgePoints: "时与分；5 分 5 分数；经过时间",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g2v1u7-q1", "g2v1u7-q2", "g2v1u7-q3"]
        ),
        CurriculumUnit(
            id: "g2v1u8", grade: 2, volume: 1, position: 8,
            title: "数学广角——搭配（一）",
            knowledgePoints: "简单排列与组合（2~3 个元素）",
            difficulty: 4, band: .l4, template: .quiz,
            questionIDs: ["g2v1u8-q1", "g2v1u8-q2", "g2v1u8-q3"]
        ),
        CurriculumUnit(
            id: "g2v1u9", grade: 2, volume: 1, position: 9,
            title: "量一量，比一比",
            knowledgePoints: "用身体尺/工具估测长度",
            difficulty: 2, band: .l2, template: .quiz,
            questionIDs: ["g2v1u9-q1", "g2v1u9-q2", "g2v1u9-q3"]
        ),
        CurriculumUnit(
            id: "g2v2u1", grade: 2, volume: 2, position: 1,
            title: "数据收集和整理",
            knowledgePoints: "调查方法；统计表；简单数据分析",
            difficulty: 2, band: .l2, template: .quiz,
            questionIDs: ["g2v2u1-q1", "g2v2u1-q2", "g2v2u1-q3"]
        ),
        CurriculumUnit(
            id: "g2v2u2", grade: 2, volume: 2, position: 2,
            title: "表内除法（一）",
            knowledgePoints: "平均分；除法的含义；2~6 口诀求商",
            difficulty: 2, band: .l2, template: .quiz,
            questionIDs: ["g2v2u2-q1", "g2v2u2-q2", "g2v2u2-q3"]
        ),
        CurriculumUnit(
            id: "g2v2u3", grade: 2, volume: 2, position: 3,
            title: "图形的运动（一）",
            knowledgePoints: "轴对称；平移；旋转",
            difficulty: 2, band: .l2, template: .quiz,
            questionIDs: ["g2v2u3-q1", "g2v2u3-q2", "g2v2u3-q3"]
        ),
        CurriculumUnit(
            id: "g2v2u4", grade: 2, volume: 2, position: 4,
            title: "表内除法（二）",
            knowledgePoints: "7~9 口诀求商；用除法解决问题",
            difficulty: 2, band: .l2, template: .quiz,
            questionIDs: ["g2v2u4-q1", "g2v2u4-q2", "g2v2u4-q3"]
        ),
        CurriculumUnit(
            id: "g2v2u5", grade: 2, volume: 2, position: 5,
            title: "混合运算",
            knowledgePoints: "运算顺序；含小括号的算式",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g2v2u5-q1", "g2v2u5-q2", "g2v2u5-q3"]
        ),
        CurriculumUnit(
            id: "g2v2u6", grade: 2, volume: 2, position: 6,
            title: "有余数的除法",
            knowledgePoints: "余数小于除数；竖式；周期问题",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g2v2u6-q1", "g2v2u6-q2", "g2v2u6-q3"]
        ),
        CurriculumUnit(
            id: "g2v2u7", grade: 2, volume: 2, position: 7,
            title: "万以内数的认识",
            knowledgePoints: "数位顺序；读写；比较大小；近似数",
            difficulty: 2, band: .l2, template: .quiz,
            questionIDs: ["g2v2u7-q1", "g2v2u7-q2", "g2v2u7-q3"]
        ),
        CurriculumUnit(
            id: "g2v2u8", grade: 2, volume: 2, position: 8,
            title: "克和千克",
            knowledgePoints: "质量单位；估重；单位选择",
            difficulty: 2, band: .l2, template: .quiz,
            questionIDs: ["g2v2u8-q1", "g2v2u8-q2", "g2v2u8-q3"]
        ),
        CurriculumUnit(
            id: "g2v2u9", grade: 2, volume: 2, position: 9,
            title: "数学广角——推理",
            knowledgePoints: "简单逻辑推理（排除法）",
            difficulty: 4, band: .l4, template: .quiz,
            questionIDs: ["g2v2u9-q1", "g2v2u9-q2", "g2v2u9-q3"]
        ),
        CurriculumUnit(
            id: "g2v2u10", grade: 2, volume: 2, position: 10,
            title: "小小设计师",
            knowledgePoints: "用平移/旋转/对称设计图案",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g2v2u10-q1", "g2v2u10-q2", "g2v2u10-q3"]
        ),
        CurriculumUnit(
            id: "g3v1u1", grade: 3, volume: 1, position: 1,
            title: "时、分、秒",
            knowledgePoints: "时、分、秒的关系；经过时间的计算",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g3v1u1-q1", "g3v1u1-q2", "g3v1u1-q3"]
        ),
        CurriculumUnit(
            id: "g3v1u2", grade: 3, volume: 1, position: 2,
            title: "万以内的加法和减法（一）",
            knowledgePoints: "口算；估算",
            difficulty: 2, band: .l2, template: .quiz,
            questionIDs: ["g3v1u2-q1", "g3v1u2-q2", "g3v1u2-q3"]
        ),
        CurriculumUnit(
            id: "g3v1u3", grade: 3, volume: 1, position: 3,
            title: "测量",
            knowledgePoints: "毫米、分米、千米；吨；单位换算",
            difficulty: 2, band: .l2, template: .quiz,
            questionIDs: ["g3v1u3-q1", "g3v1u3-q2", "g3v1u3-q3"]
        ),
        CurriculumUnit(
            id: "g3v1u4", grade: 3, volume: 1, position: 4,
            title: "万以内的加法和减法（二）",
            knowledgePoints: "三位数笔算加减；验算",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g3v1u4-q1", "g3v1u4-q2", "g3v1u4-q3"]
        ),
        CurriculumUnit(
            id: "g3v1u5", grade: 3, volume: 1, position: 5,
            title: "倍的认识",
            knowledgePoints: "倍的意义；求一个数是另一个数的几倍",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g3v1u5-q1", "g3v1u5-q2", "g3v1u5-q3"]
        ),
        CurriculumUnit(
            id: "g3v1u6", grade: 3, volume: 1, position: 6,
            title: "多位数乘一位数",
            knowledgePoints: "笔算乘法；进位；估算",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g3v1u6-q1", "g3v1u6-q2", "g3v1u6-q3"]
        ),
        CurriculumUnit(
            id: "g3v1u7", grade: 3, volume: 1, position: 7,
            title: "数字编码",
            knowledgePoints: "身份证号、邮政编码的编码规则",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g3v1u7-q1", "g3v1u7-q2", "g3v1u7-q3"]
        ),
        CurriculumUnit(
            id: "g3v1u8", grade: 3, volume: 1, position: 8,
            title: "长方形和正方形",
            knowledgePoints: "特征；周长的含义与计算",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g3v1u8-q1", "g3v1u8-q2", "g3v1u8-q3"]
        ),
        CurriculumUnit(
            id: "g3v1u9", grade: 3, volume: 1, position: 9,
            title: "分数的初步认识",
            knowledgePoints: "几分之一；几分之几；同分母分数加减",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g3v1u9-q1", "g3v1u9-q2", "g3v1u9-q3"]
        ),
        CurriculumUnit(
            id: "g3v1u10", grade: 3, volume: 1, position: 10,
            title: "数学广角——集合",
            knowledgePoints: "重叠问题；韦恩图",
            difficulty: 4, band: .l4, template: .quiz,
            questionIDs: ["g3v1u10-q1", "g3v1u10-q2", "g3v1u10-q3"]
        ),
        CurriculumUnit(
            id: "g3v2u1", grade: 3, volume: 2, position: 1,
            title: "位置与方向（一）",
            knowledgePoints: "东南西北；地图方向；路线描述",
            difficulty: 2, band: .l2, template: .quiz,
            questionIDs: ["g3v2u1-q1", "g3v2u1-q2", "g3v2u1-q3"]
        ),
        CurriculumUnit(
            id: "g3v2u2", grade: 3, volume: 2, position: 2,
            title: "除数是一位数的除法",
            knowledgePoints: "笔算除法；估算；验算",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g3v2u2-q1", "g3v2u2-q2", "g3v2u2-q3"]
        ),
        CurriculumUnit(
            id: "g3v2u3", grade: 3, volume: 2, position: 3,
            title: "复式统计表",
            knowledgePoints: "两个维度的统计表；读数与比较",
            difficulty: 2, band: .l2, template: .quiz,
            questionIDs: ["g3v2u3-q1", "g3v2u3-q2", "g3v2u3-q3"]
        ),
        CurriculumUnit(
            id: "g3v2u4", grade: 3, volume: 2, position: 4,
            title: "两位数乘两位数",
            knowledgePoints: "笔算乘法；估算",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g3v2u4-q1", "g3v2u4-q2", "g3v2u4-q3"]
        ),
        CurriculumUnit(
            id: "g3v2u5", grade: 3, volume: 2, position: 5,
            title: "面积",
            knowledgePoints: "面积单位；长方形、正方形面积；单位换算",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g3v2u5-q1", "g3v2u5-q2", "g3v2u5-q3"]
        ),
        CurriculumUnit(
            id: "g3v2u6", grade: 3, volume: 2, position: 6,
            title: "年、月、日",
            knowledgePoints: "平年与闰年；24 时计时法；经过时间",
            difficulty: 2, band: .l2, template: .quiz,
            questionIDs: ["g3v2u6-q1", "g3v2u6-q2", "g3v2u6-q3"]
        ),
        CurriculumUnit(
            id: "g3v2u7", grade: 3, volume: 2, position: 7,
            title: "制作活动日历",
            knowledgePoints: "综合运用年月日知识",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g3v2u7-q1", "g3v2u7-q2", "g3v2u7-q3"]
        ),
        CurriculumUnit(
            id: "g3v2u8", grade: 3, volume: 2, position: 8,
            title: "小数的初步认识",
            knowledgePoints: "一位小数的读写；比较大小；简单加减",
            difficulty: 2, band: .l2, template: .quiz,
            questionIDs: ["g3v2u8-q1", "g3v2u8-q2", "g3v2u8-q3"]
        ),
        CurriculumUnit(
            id: "g3v2u9", grade: 3, volume: 2, position: 9,
            title: "数学广角——搭配（二）",
            knowledgePoints: "排列组合；乘法原理的雏形",
            difficulty: 4, band: .l4, template: .quiz,
            questionIDs: ["g3v2u9-q1", "g3v2u9-q2", "g3v2u9-q3"]
        ),
        CurriculumUnit(
            id: "g4v1u1", grade: 4, volume: 1, position: 1,
            title: "大数的认识",
            knowledgePoints: "亿以内数的读写；数位顺序；近似数；改写",
            difficulty: 2, band: .l2, template: .quiz,
            questionIDs: ["g4v1u1-q1", "g4v1u1-q2", "g4v1u1-q3"]
        ),
        CurriculumUnit(
            id: "g4v1u2", grade: 4, volume: 1, position: 2,
            title: "亿有多大",
            knowledgePoints: "大数的量感与估算",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g4v1u2-q1", "g4v1u2-q2", "g4v1u2-q3"]
        ),
        CurriculumUnit(
            id: "g4v1u3", grade: 4, volume: 1, position: 3,
            title: "公顷和平方千米",
            knowledgePoints: "面积单位换算与量感",
            difficulty: 2, band: .l2, template: .quiz,
            questionIDs: ["g4v1u3-q1", "g4v1u3-q2", "g4v1u3-q3"]
        ),
        CurriculumUnit(
            id: "g4v1u4", grade: 4, volume: 1, position: 4,
            title: "角的度量",
            knowledgePoints: "量角器的使用；角的分类；画指定度数的角",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g4v1u4-q1", "g4v1u4-q2", "g4v1u4-q3"]
        ),
        CurriculumUnit(
            id: "g4v1u5", grade: 4, volume: 1, position: 5,
            title: "三位数乘两位数",
            knowledgePoints: "笔算乘法；积的变化规律",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g4v1u5-q1", "g4v1u5-q2", "g4v1u5-q3"]
        ),
        CurriculumUnit(
            id: "g4v1u6", grade: 4, volume: 1, position: 6,
            title: "平行四边形和梯形",
            knowledgePoints: "平行与垂直；底与高",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g4v1u6-q1", "g4v1u6-q2", "g4v1u6-q3"]
        ),
        CurriculumUnit(
            id: "g4v1u7", grade: 4, volume: 1, position: 7,
            title: "除数是两位数的除法",
            knowledgePoints: "试商与调商；商的变化规律",
            difficulty: 4, band: .l4, template: .quiz,
            questionIDs: ["g4v1u7-q1", "g4v1u7-q2", "g4v1u7-q3"]
        ),
        CurriculumUnit(
            id: "g4v1u8", grade: 4, volume: 1, position: 8,
            title: "条形统计图",
            knowledgePoints: "一格代表多个单位；读图比较",
            difficulty: 2, band: .l2, template: .quiz,
            questionIDs: ["g4v1u8-q1", "g4v1u8-q2", "g4v1u8-q3"]
        ),
        CurriculumUnit(
            id: "g4v1u9", grade: 4, volume: 1, position: 9,
            title: "数学广角——优化",
            knowledgePoints: "沏茶问题；烙饼问题（最短时间）",
            difficulty: 4, band: .l4, template: .quiz,
            questionIDs: ["g4v1u9-q1", "g4v1u9-q2", "g4v1u9-q3"]
        ),
        CurriculumUnit(
            id: "g4v2u1", grade: 4, volume: 2, position: 1,
            title: "四则运算",
            knowledgePoints: "运算顺序；括号；关于 0 的运算",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g4v2u1-q1", "g4v2u1-q2", "g4v2u1-q3"]
        ),
        CurriculumUnit(
            id: "g4v2u2", grade: 4, volume: 2, position: 2,
            title: "观察物体（二）",
            knowledgePoints: "三视图初步",
            difficulty: 2, band: .l2, template: .quiz,
            questionIDs: ["g4v2u2-q1", "g4v2u2-q2", "g4v2u2-q3"]
        ),
        CurriculumUnit(
            id: "g4v2u3", grade: 4, volume: 2, position: 3,
            title: "运算律",
            knowledgePoints: "加法/乘法交换律、结合律、分配律；简便计算",
            difficulty: 4, band: .l4, template: .quiz,
            questionIDs: ["g4v2u3-q1", "g4v2u3-q2", "g4v2u3-q3"]
        ),
        CurriculumUnit(
            id: "g4v2u4", grade: 4, volume: 2, position: 4,
            title: "小数的意义和性质",
            knowledgePoints: "小数的意义；小数点移动；近似数",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g4v2u4-q1", "g4v2u4-q2", "g4v2u4-q3"]
        ),
        CurriculumUnit(
            id: "g4v2u5", grade: 4, volume: 2, position: 5,
            title: "三角形",
            knowledgePoints: "稳定性；三边关系；内角和 180°；分类",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g4v2u5-q1", "g4v2u5-q2", "g4v2u5-q3"]
        ),
        CurriculumUnit(
            id: "g4v2u6", grade: 4, volume: 2, position: 6,
            title: "小数的加法和减法",
            knowledgePoints: "竖式对齐；简便计算",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g4v2u6-q1", "g4v2u6-q2", "g4v2u6-q3"]
        ),
        CurriculumUnit(
            id: "g4v2u7", grade: 4, volume: 2, position: 7,
            title: "图形的运动（二）",
            knowledgePoints: "轴对称；平移",
            difficulty: 2, band: .l2, template: .quiz,
            questionIDs: ["g4v2u7-q1", "g4v2u7-q2", "g4v2u7-q3"]
        ),
        CurriculumUnit(
            id: "g4v2u8", grade: 4, volume: 2, position: 8,
            title: "平均数与条形统计图",
            knowledgePoints: "平均数的意义与计算；复式条形图",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g4v2u8-q1", "g4v2u8-q2", "g4v2u8-q3"]
        ),
        CurriculumUnit(
            id: "g4v2u9", grade: 4, volume: 2, position: 9,
            title: "营养午餐",
            knowledgePoints: "用统计与搭配解决实际问题",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g4v2u9-q1", "g4v2u9-q2", "g4v2u9-q3"]
        ),
        CurriculumUnit(
            id: "g4v2u10", grade: 4, volume: 2, position: 10,
            title: "数学广角——鸡兔同笼",
            knowledgePoints: "假设法",
            difficulty: 4, band: .l4, template: .quiz,
            questionIDs: ["g4v2u10-q1", "g4v2u10-q2", "g4v2u10-q3"]
        ),
        CurriculumUnit(
            id: "g5v1u1", grade: 5, volume: 1, position: 1,
            title: "小数乘法",
            knowledgePoints: "小数乘整数/小数；积的近似数；运算律简算",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g5v1u1-q1", "g5v1u1-q2", "g5v1u1-q3"]
        ),
        CurriculumUnit(
            id: "g5v1u2", grade: 5, volume: 1, position: 2,
            title: "位置",
            knowledgePoints: "用数对确定位置",
            difficulty: 2, band: .l2, template: .quiz,
            questionIDs: ["g5v1u2-q1", "g5v1u2-q2", "g5v1u2-q3"]
        ),
        CurriculumUnit(
            id: "g5v1u3", grade: 5, volume: 1, position: 3,
            title: "小数除法",
            knowledgePoints: "除数是小数的除法；循环小数；商的近似",
            difficulty: 4, band: .l4, template: .quiz,
            questionIDs: ["g5v1u3-q1", "g5v1u3-q2", "g5v1u3-q3"]
        ),
        CurriculumUnit(
            id: "g5v1u4", grade: 5, volume: 1, position: 4,
            title: "可能性",
            knowledgePoints: "随机现象；可能性大小比较",
            difficulty: 2, band: .l2, template: .quiz,
            questionIDs: ["g5v1u4-q1", "g5v1u4-q2", "g5v1u4-q3"]
        ),
        CurriculumUnit(
            id: "g5v1u5", grade: 5, volume: 1, position: 5,
            title: "简易方程",
            knowledgePoints: "用字母表示数；等式的性质；解方程；列方程解应用题",
            difficulty: 5, band: .l5, template: .quiz,
            questionIDs: ["g5v1u5-q1", "g5v1u5-q2", "g5v1u5-q3"]
        ),
        CurriculumUnit(
            id: "g5v1u6", grade: 5, volume: 1, position: 6,
            title: "多边形的面积",
            knowledgePoints: "平行四边形、三角形、梯形面积；组合图形",
            difficulty: 4, band: .l4, template: .quiz,
            questionIDs: ["g5v1u6-q1", "g5v1u6-q2", "g5v1u6-q3"]
        ),
        CurriculumUnit(
            id: "g5v1u7", grade: 5, volume: 1, position: 7,
            title: "数学广角——植树问题",
            knowledgePoints: "两端种、一端种、两端不种三种模型",
            difficulty: 4, band: .l4, template: .quiz,
            questionIDs: ["g5v1u7-q1", "g5v1u7-q2", "g5v1u7-q3"]
        ),
        CurriculumUnit(
            id: "g5v1u8", grade: 5, volume: 1, position: 8,
            title: "掷一掷",
            knowledgePoints: "用可能性解释游戏公平性",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g5v1u8-q1", "g5v1u8-q2", "g5v1u8-q3"]
        ),
        CurriculumUnit(
            id: "g5v2u1", grade: 5, volume: 2, position: 1,
            title: "观察物体（三）",
            knowledgePoints: "根据三视图搭立体图形",
            difficulty: 2, band: .l2, template: .quiz,
            questionIDs: ["g5v2u1-q1", "g5v2u1-q2", "g5v2u1-q3"]
        ),
        CurriculumUnit(
            id: "g5v2u2", grade: 5, volume: 2, position: 2,
            title: "因数和倍数",
            knowledgePoints: "因数与倍数；质数与合数；2/3/5 的整除特征；最大公因数与最小公倍数",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g5v2u2-q1", "g5v2u2-q2", "g5v2u2-q3"]
        ),
        CurriculumUnit(
            id: "g5v2u3", grade: 5, volume: 2, position: 3,
            title: "长方体和正方体",
            knowledgePoints: "表面积；体积；容积；体积单位换算",
            difficulty: 4, band: .l4, template: .quiz,
            questionIDs: ["g5v2u3-q1", "g5v2u3-q2", "g5v2u3-q3"]
        ),
        CurriculumUnit(
            id: "g5v2u4", grade: 5, volume: 2, position: 4,
            title: "探索图形",
            knowledgePoints: "正方体涂色表面小方块计数",
            difficulty: 4, band: .l4, template: .quiz,
            questionIDs: ["g5v2u4-q1", "g5v2u4-q2", "g5v2u4-q3"]
        ),
        CurriculumUnit(
            id: "g5v2u5", grade: 5, volume: 2, position: 5,
            title: "分数的意义和性质",
            knowledgePoints: "分数的意义；约分与通分；分数与小数互化",
            difficulty: 4, band: .l4, template: .quiz,
            questionIDs: ["g5v2u5-q1", "g5v2u5-q2", "g5v2u5-q3"]
        ),
        CurriculumUnit(
            id: "g5v2u6", grade: 5, volume: 2, position: 6,
            title: "图形的运动（三）",
            knowledgePoints: "旋转的三要素（中心、方向、角度）",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g5v2u6-q1", "g5v2u6-q2", "g5v2u6-q3"]
        ),
        CurriculumUnit(
            id: "g5v2u7", grade: 5, volume: 2, position: 7,
            title: "分数的加法和减法",
            knowledgePoints: "异分母加减；分数混合运算",
            difficulty: 4, band: .l4, template: .quiz,
            questionIDs: ["g5v2u7-q1", "g5v2u7-q2", "g5v2u7-q3"]
        ),
        CurriculumUnit(
            id: "g5v2u8", grade: 5, volume: 2, position: 8,
            title: "怎样通知最快",
            knowledgePoints: "最优通知方案（2 的倍数增长）",
            difficulty: 4, band: .l4, template: .quiz,
            questionIDs: ["g5v2u8-q1", "g5v2u8-q2", "g5v2u8-q3"]
        ),
        CurriculumUnit(
            id: "g5v2u9", grade: 5, volume: 2, position: 9,
            title: "折线统计图",
            knowledgePoints: "单式/复式折线图；趋势判断",
            difficulty: 2, band: .l2, template: .quiz,
            questionIDs: ["g5v2u9-q1", "g5v2u9-q2", "g5v2u9-q3"]
        ),
        CurriculumUnit(
            id: "g5v2u10", grade: 5, volume: 2, position: 10,
            title: "数学广角——找次品",
            knowledgePoints: "最优分组策略",
            difficulty: 4, band: .l4, template: .quiz,
            questionIDs: ["g5v2u10-q1", "g5v2u10-q2", "g5v2u10-q3"]
        ),
        CurriculumUnit(
            id: "g6v1u1", grade: 6, volume: 1, position: 1,
            title: "分数乘法",
            knowledgePoints: "分数乘法的意义与计算；运算律推广到分数",
            difficulty: 4, band: .l4, template: .quiz,
            questionIDs: ["g6v1u1-q1", "g6v1u1-q2", "g6v1u1-q3"]
        ),
        CurriculumUnit(
            id: "g6v1u2", grade: 6, volume: 1, position: 2,
            title: "位置与方向（二）",
            knowledgePoints: "用方向和距离确定位置；路线图",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g6v1u2-q1", "g6v1u2-q2", "g6v1u2-q3"]
        ),
        CurriculumUnit(
            id: "g6v1u3", grade: 6, volume: 1, position: 3,
            title: "分数除法",
            knowledgePoints: "倒数；分数除法计算；解决问题",
            difficulty: 4, band: .l4, template: .quiz,
            questionIDs: ["g6v1u3-q1", "g6v1u3-q2", "g6v1u3-q3"]
        ),
        CurriculumUnit(
            id: "g6v1u4", grade: 6, volume: 1, position: 4,
            title: "比",
            knowledgePoints: "比的意义；化简比；按比分配",
            difficulty: 4, band: .l4, template: .quiz,
            questionIDs: ["g6v1u4-q1", "g6v1u4-q2", "g6v1u4-q3"]
        ),
        CurriculumUnit(
            id: "g6v1u5", grade: 6, volume: 1, position: 5,
            title: "圆",
            knowledgePoints: "圆的特征；周长；面积；扇形",
            difficulty: 4, band: .l4, template: .quiz,
            questionIDs: ["g6v1u5-q1", "g6v1u5-q2", "g6v1u5-q3"]
        ),
        CurriculumUnit(
            id: "g6v1u6", grade: 6, volume: 1, position: 6,
            title: "百分数（一）",
            knowledgePoints: "百分数的意义；与分数、小数互化；求百分之几",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g6v1u6-q1", "g6v1u6-q2", "g6v1u6-q3"]
        ),
        CurriculumUnit(
            id: "g6v1u7", grade: 6, volume: 1, position: 7,
            title: "扇形统计图",
            knowledgePoints: "各部分占总体的百分比",
            difficulty: 2, band: .l2, template: .quiz,
            questionIDs: ["g6v1u7-q1", "g6v1u7-q2", "g6v1u7-q3"]
        ),
        CurriculumUnit(
            id: "g6v1u8", grade: 6, volume: 1, position: 8,
            title: "确定起跑线",
            knowledgePoints: "圆周长差与跑道设计",
            difficulty: 4, band: .l4, template: .quiz,
            questionIDs: ["g6v1u8-q1", "g6v1u8-q2", "g6v1u8-q3"]
        ),
        CurriculumUnit(
            id: "g6v1u9", grade: 6, volume: 1, position: 9,
            title: "数学广角——数与形",
            knowledgePoints: "数形结合；规律求和",
            difficulty: 5, band: .l5, template: .quiz,
            questionIDs: ["g6v1u9-q1", "g6v1u9-q2", "g6v1u9-q3"]
        ),
        CurriculumUnit(
            id: "g6v2u1", grade: 6, volume: 2, position: 1,
            title: "负数",
            knowledgePoints: "正负数的意义；数轴；比较大小",
            difficulty: 3, band: .l3, template: .quiz,
            questionIDs: ["g6v2u1-q1", "g6v2u1-q2", "g6v2u1-q3"]
        ),
        CurriculumUnit(
            id: "g6v2u2", grade: 6, volume: 2, position: 2,
            title: "百分数（二）",
            knowledgePoints: "折扣、成数、税率、利率",
            difficulty: 4, band: .l4, template: .quiz,
            questionIDs: ["g6v2u2-q1", "g6v2u2-q2", "g6v2u2-q3"]
        ),
        CurriculumUnit(
            id: "g6v2u3", grade: 6, volume: 2, position: 3,
            title: "生活与百分数",
            knowledgePoints: "百分数在生活中的综合应用",
            difficulty: 4, band: .l4, template: .quiz,
            questionIDs: ["g6v2u3-q1", "g6v2u3-q2", "g6v2u3-q3"]
        ),
        CurriculumUnit(
            id: "g6v2u4", grade: 6, volume: 2, position: 4,
            title: "圆柱与圆锥",
            knowledgePoints: "圆柱表面积与体积；圆锥体积；旋转形成",
            difficulty: 5, band: .l5, template: .quiz,
            questionIDs: ["g6v2u4-q1", "g6v2u4-q2", "g6v2u4-q3"]
        ),
        CurriculumUnit(
            id: "g6v2u5", grade: 6, volume: 2, position: 5,
            title: "比例",
            knowledgePoints: "比例的意义与性质；正反比例；比例尺；图形放大缩小",
            difficulty: 5, band: .l5, template: .quiz,
            questionIDs: ["g6v2u5-q1", "g6v2u5-q2", "g6v2u5-q3"]
        ),
        CurriculumUnit(
            id: "g6v2u6", grade: 6, volume: 2, position: 6,
            title: "自行车里的数学",
            knowledgePoints: "齿轮比与行驶距离",
            difficulty: 5, band: .l5, template: .quiz,
            questionIDs: ["g6v2u6-q1", "g6v2u6-q2", "g6v2u6-q3"]
        ),
        CurriculumUnit(
            id: "g6v2u7", grade: 6, volume: 2, position: 7,
            title: "数学广角——鸽巢问题",
            knowledgePoints: "抽屉原理",
            difficulty: 5, band: .l5, template: .quiz,
            questionIDs: ["g6v2u7-q1", "g6v2u7-q2", "g6v2u7-q3"]
        ),
    ]

    /// 每个单元的题目（一年级上册 6 道，其余 3 道）：题干、选项、答案、可视化描述、配图。
    public static let questions: [QuizQuestion] = [
        QuizQuestion(id: "g1v1u1-q1", unitID: "g1v1u1", stem: "数一数，图中有几颗星星？", options: ["2", "3", "4"], answerIndex: 1, visualNote: "屏幕上的彩色星星，选项为数字卡", difficulty: 1, visual: QuizVisual(layout: .stack, rows: [QuizVisual.Row(items: ["⭐️", "⭐️", "⭐️"])])),
        QuizQuestion(id: "g1v1u1-q2", unitID: "g1v1u1", stem: "第一排 5 颗糖，第二排 4 颗糖，哪一排多？", options: ["第一排", "第二排", "一样多"], answerIndex: 0, visualNote: "上下两排糖果一一对应排列，多余的糖高亮", difficulty: 1, visual: QuizVisual(layout: .stack, rows: [QuizVisual.Row(caption: "第一排", items: ["🍬", "🍬", "🍬", "🍬", "🍬"]), QuizVisual.Row(caption: "第二排", items: ["🍬", "🍬", "🍬", "🍬"])])),
        QuizQuestion(id: "g1v1u1-q3", unitID: "g1v1u1", stem: "数一数，图中有几只小鸭子？", options: ["5", "6", "7"], answerIndex: 1, visualNote: "小鸭子错落排列，点一只消失一只", difficulty: 1, visual: QuizVisual(layout: .scattered, rows: [QuizVisual.Row(items: ["🐥", "🐥", "🐥", "🐥", "🐥", "🐥"])])),
        QuizQuestion(id: "g1v1u1-q4", unitID: "g1v1u1", stem: "5 个苹果和 3 个梨，哪种水果多？", options: ["苹果", "梨", "一样多"], answerIndex: 0, visualNote: "两行水果一一对应摆放，苹果那一行多出 2 个", difficulty: 1, visual: QuizVisual(layout: .stack, rows: [QuizVisual.Row(caption: "苹果", items: ["🍎", "🍎", "🍎", "🍎", "🍎"]), QuizVisual.Row(caption: "梨", items: ["🍐", "🍐", "🍐"])])),
        QuizQuestion(id: "g1v1u1-q5", unitID: "g1v1u1", stem: "数一数，图中有几朵小花？", options: ["7", "8", "9"], answerIndex: 1, visualNote: "小花散落在草地上，点一朵变暗一朵", difficulty: 1, visual: QuizVisual(layout: .scattered, rows: [QuizVisual.Row(items: ["🌸", "🌸", "🌸", "🌸", "🌸", "🌸", "🌸", "🌸"])])),
        QuizQuestion(id: "g1v1u1-q6", unitID: "g1v1u1", stem: "小熊排第 3，小兔排第 5，谁排得更靠前？", options: ["小熊", "小兔", "一样靠前"], answerIndex: 0, visualNote: "五个小动物从左到右排队，标出第 3 和第 5", difficulty: 1, visual: QuizVisual(layout: .queue, rows: [QuizVisual.Row(items: ["🐱", "🐶", "🐻", "🐷", "🐰"], numbered: true, highlight: [3, 5])])),
        QuizQuestion(id: "g1v1u2-q1", unitID: "g1v1u2", stem: "小超人站在树的哪个位置？", options: ["上面", "下面", "旁边"], answerIndex: 0, visualNote: "小超人站在树顶，树在画面中央", difficulty: 1),
        QuizQuestion(id: "g1v1u2-q2", unitID: "g1v1u2", stem: "小猫在小狗后面，谁在前面？", options: ["小猫", "小狗", "一样"], answerIndex: 1, visualNote: "两只小动物一前一后排成一列", difficulty: 1),
        QuizQuestion(id: "g1v1u2-q3", unitID: "g1v1u2", stem: "从左边数，苹果排第几个？", options: ["1", "2", "3"], answerIndex: 1, visualNote: "三个水果横排，苹果居中", difficulty: 1),
        QuizQuestion(id: "g1v1u2-q4", unitID: "g1v1u2", stem: "小兔子藏在盒子的下面，小兔子在盒子的哪一边？", options: ["上面", "下面", "里面"], answerIndex: 1, visualNote: "盒子在上、小兔子在下，虚线标出位置", difficulty: 1),
        QuizQuestion(id: "g1v1u2-q5", unitID: "g1v1u2", stem: "小红站在小刚的左边，谁站在右边？", options: ["小红", "小刚", "没有人"], answerIndex: 1, visualNote: "两个小朋友并排站，左边标小红", difficulty: 1),
        QuizQuestion(id: "g1v1u2-q6", unitID: "g1v1u2", stem: "小鸟在树的上面，小蚂蚁在树的下面，谁的位置更低？", options: ["小鸟", "小蚂蚁", "一样高"], answerIndex: 1, visualNote: "树顶一只小鸟，树根一只蚂蚁", difficulty: 1),
        QuizQuestion(id: "g1v1u3-q1", unitID: "g1v1u3", stem: "3 + 2 = ？", options: ["4", "5", "6"], answerIndex: 1, visualNote: "两堆彩虹球合并，3 颗加 2 颗", difficulty: 2),
        QuizQuestion(id: "g1v1u3-q2", unitID: "g1v1u3", stem: "5 - 3 = ？", options: ["1", "2", "3"], answerIndex: 1, visualNote: "5 颗糖划掉 3 颗，剩几颗", difficulty: 2),
        QuizQuestion(id: "g1v1u3-q3", unitID: "g1v1u3", stem: "0 表示什么？", options: ["一个也没有", "有一个", "有十个"], answerIndex: 0, visualNote: "空盘子画面，盘子里没有任何东西", difficulty: 2),
        QuizQuestion(id: "g1v1u3-q4", unitID: "g1v1u3", stem: "4 + 1 = ？", options: ["4", "5", "6"], answerIndex: 1, visualNote: "4 颗彩虹球再飞来 1 颗", difficulty: 2),
        QuizQuestion(id: "g1v1u3-q5", unitID: "g1v1u3", stem: "5 - 2 = ？", options: ["2", "3", "4"], answerIndex: 1, visualNote: "5 个苹果拿走 2 个，剩下的高亮", difficulty: 2),
        QuizQuestion(id: "g1v1u3-q6", unitID: "g1v1u3", stem: "小明有 2 颗糖，妈妈又给他 3 颗，一共有几颗？", options: ["4", "5", "6"], answerIndex: 1, visualNote: "两堆糖合并，2 颗加 3 颗", difficulty: 2),
        QuizQuestion(id: "g1v1u4-q1", unitID: "g1v1u4", stem: "皮球是什么形状？", options: ["球", "正方体", "长方体"], answerIndex: 0, visualNote: "皮球 3D 模型可旋转", difficulty: 1),
        QuizQuestion(id: "g1v1u4-q2", unitID: "g1v1u4", stem: "魔方（正方体）有几个面？", options: ["4", "6", "8"], answerIndex: 1, visualNote: "魔方展开图逐面高亮", difficulty: 1),
        QuizQuestion(id: "g1v1u4-q3", unitID: "g1v1u4", stem: "易拉罐像哪种立体图形？", options: ["圆柱", "球", "正方体"], answerIndex: 0, visualNote: "易拉罐 3D 模型与三种立体图形对照", difficulty: 1),
        QuizQuestion(id: "g1v1u4-q4", unitID: "g1v1u4", stem: "正方体的每个面是什么形状？", options: ["正方形", "三角形", "圆"], answerIndex: 0, visualNote: "正方体旋转，逐个面单独高亮", difficulty: 1),
        QuizQuestion(id: "g1v1u4-q5", unitID: "g1v1u4", stem: "圆柱的上下两个面一样大吗？", options: ["一样大", "上面大", "下面大"], answerIndex: 0, visualNote: "圆柱上下底面同时高亮，叠在一起比较", difficulty: 1),
        QuizQuestion(id: "g1v1u4-q6", unitID: "g1v1u4", stem: "哪个立体图形能到处滚动，而且没有平平的面？", options: ["球", "长方体", "圆柱"], answerIndex: 0, visualNote: "三个图形依次在斜坡上滚动，球滚得最远", difficulty: 1),
        QuizQuestion(id: "g1v1u5-q1", unitID: "g1v1u5", stem: "7 + 3 = ？", options: ["9", "10", "11"], answerIndex: 1, visualNote: "十格阵先摆 7 颗，再补 3 颗", difficulty: 2),
        QuizQuestion(id: "g1v1u5-q2", unitID: "g1v1u5", stem: "10 - 4 = ？", options: ["5", "6", "7"], answerIndex: 1, visualNote: "十格阵中划掉 4 颗", difficulty: 2),
        QuizQuestion(id: "g1v1u5-q3", unitID: "g1v1u5", stem: "2 + 3 + 4 = ？", options: ["8", "9", "10"], answerIndex: 1, visualNote: "三组彩虹球依次合并", difficulty: 2),
        QuizQuestion(id: "g1v1u5-q4", unitID: "g1v1u5", stem: "6 + 4 = ？", options: ["9", "10", "11"], answerIndex: 1, visualNote: "6 颗宝石加 4 颗，凑成十", difficulty: 2),
        QuizQuestion(id: "g1v1u5-q5", unitID: "g1v1u5", stem: "9 - 5 = ？", options: ["3", "4", "5"], answerIndex: 1, visualNote: "9 个气球飘走 5 个", difficulty: 2),
        QuizQuestion(id: "g1v1u5-q6", unitID: "g1v1u5", stem: "10 - 3 - 2 = ？", options: ["4", "5", "6"], answerIndex: 1, visualNote: "10 颗糖先拿走 3 颗再拿走 2 颗", difficulty: 2),
        QuizQuestion(id: "g1v1u6-q1", unitID: "g1v1u6", stem: "13 里面有几个十和几个一？", options: ["1 个十 3 个一", "3 个十 1 个一", "13 个一"], answerIndex: 0, visualNote: "十格阵旁边还有一些单颗，请自己数一数", difficulty: 2),
        QuizQuestion(id: "g1v1u6-q2", unitID: "g1v1u6", stem: "10 + 5 = ？", options: ["14", "15", "16"], answerIndex: 1, visualNote: "一整排 10 颗加 5 颗", difficulty: 2),
        QuizQuestion(id: "g1v1u6-q3", unitID: "g1v1u6", stem: "16 的前面一个数是几？", options: ["15", "17", "16"], answerIndex: 0, visualNote: "数轴片段高亮 16 左侧", difficulty: 2),
        QuizQuestion(id: "g1v1u6-q4", unitID: "g1v1u6", stem: "18 是由几个十和几个一组成的？", options: ["1 个十 8 个一", "8 个十 1 个一", "18 个十"], answerIndex: 0, visualNote: "数位盘的十位和个位上放着圆片", difficulty: 2),
        QuizQuestion(id: "g1v1u6-q5", unitID: "g1v1u6", stem: "12 后面一个数是几？", options: ["11", "13", "14"], answerIndex: 1, visualNote: "数轴 10 到 15，12 的右边高亮", difficulty: 2),
        QuizQuestion(id: "g1v1u6-q6", unitID: "g1v1u6", stem: "10 + 7 = ？", options: ["16", "17", "18"], answerIndex: 1, visualNote: "一捆十根小棒加 7 根单根", difficulty: 2),
        QuizQuestion(id: "g1v1u7-q1", unitID: "g1v1u7", stem: "钟面上时针指向 3，分针指向 12，是几点？", options: ["3 时", "12 时", "6 时"], answerIndex: 0, visualNote: "钟面模型，时针在 3、分针在 12", difficulty: 1),
        QuizQuestion(id: "g1v1u7-q2", unitID: "g1v1u7", stem: "整点时，分针指向哪里？", options: ["12", "8", "6"], answerIndex: 0, visualNote: "整点钟面示范", difficulty: 1),
        QuizQuestion(id: "g1v1u7-q3", unitID: "g1v1u7", stem: "时针一天要转几圈？", options: ["1 圈", "2 圈", "3 圈"], answerIndex: 1, visualNote: "一天 24 小时，时针绕着表盘走", difficulty: 1),
        QuizQuestion(id: "g1v1u7-q4", unitID: "g1v1u7", stem: "半时的时候，分针指向哪里？", options: ["6", "12", "3"], answerIndex: 0, visualNote: "表盘上分针指着半圈，时针停在两个数字中间", difficulty: 1),
        QuizQuestion(id: "g1v1u7-q5", unitID: "g1v1u7", stem: "时针指向 9，分针指向 12，是几点？", options: ["9 时", "12 时", "6 时"], answerIndex: 0, visualNote: "表盘上时针和分针各指着一个数字", difficulty: 1),
        QuizQuestion(id: "g1v1u7-q6", unitID: "g1v1u7", stem: "下面哪个时刻，分针正好指着 12？", options: ["3 时", "3 时半", "6 时半"], answerIndex: 0, visualNote: "三个表盘并排，分针位置逐个高亮", difficulty: 1),
        QuizQuestion(id: "g1v1u8-q1", unitID: "g1v1u8", stem: "9 + 5 = ？", options: ["13", "14", "15"], answerIndex: 1, visualNote: "拆 5 成 1+4，1 补进十格阵", difficulty: 3),
        QuizQuestion(id: "g1v1u8-q2", unitID: "g1v1u8", stem: "8 + 7 = ？", options: ["14", "15", "16"], answerIndex: 1, visualNote: "拆 7 成 2+5，2 补进十格阵", difficulty: 3),
        QuizQuestion(id: "g1v1u8-q3", unitID: "g1v1u8", stem: "算 9 + 6 时，把 6 分成 1 和几？", options: ["5", "6", "4"], answerIndex: 0, visualNote: "凑十动画高亮拆分数", difficulty: 3),
        QuizQuestion(id: "g1v1u8-q4", unitID: "g1v1u8", stem: "7 + 5 = ？", options: ["11", "12", "13"], answerIndex: 1, visualNote: "7 颗星星凑十，先拿 3 颗", difficulty: 3),
        QuizQuestion(id: "g1v1u8-q5", unitID: "g1v1u8", stem: "9 + 9 = ？", options: ["17", "18", "19"], answerIndex: 1, visualNote: "两盒各 9 颗宝石合并", difficulty: 3),
        QuizQuestion(id: "g1v1u8-q6", unitID: "g1v1u8", stem: "算 8 + 6 时，把 6 分成 2 和几？", options: ["3", "4", "5"], answerIndex: 1, visualNote: "8 先补成十，再看 6 拆开后还剩几", difficulty: 3),
        QuizQuestion(id: "g1v1u9-q1", unitID: "g1v1u9", stem: "4 + 5 = ？", options: ["8", "9", "10"], answerIndex: 1, visualNote: "彩虹乐园综合关：两组球合并", difficulty: 2),
        QuizQuestion(id: "g1v1u9-q2", unitID: "g1v1u9", stem: "12 - 2 = ？", options: ["9", "10", "11"], answerIndex: 1, visualNote: "综合关：12 颗划掉 2 颗", difficulty: 2),
        QuizQuestion(id: "g1v1u9-q3", unitID: "g1v1u9", stem: "8 + 8 = ？", options: ["15", "16", "17"], answerIndex: 1, visualNote: "综合关：两组 8 颗合并", difficulty: 2),
        QuizQuestion(id: "g1v2u1-q1", unitID: "g1v2u1", stem: "红领巾是什么形状？", options: ["三角形", "正方形", "圆"], answerIndex: 0, visualNote: "红领巾实物图与形状轮廓叠加", difficulty: 1),
        QuizQuestion(id: "g1v2u1-q2", unitID: "g1v2u1", stem: "正方形和长方形都有几个角？", options: ["3", "4", "5"], answerIndex: 1, visualNote: "图形四角逐个点亮", difficulty: 1),
        QuizQuestion(id: "g1v2u1-q3", unitID: "g1v2u1", stem: "圆有几条直直的边？", options: ["0", "1", "4"], answerIndex: 0, visualNote: "圆用滚动动画展示没有直边", difficulty: 1),
        QuizQuestion(id: "g1v2u2-q1", unitID: "g1v2u2", stem: "15 - 8 = ？", options: ["6", "7", "8"], answerIndex: 1, visualNote: "破十法：10 颗拆开减 8", difficulty: 3),
        QuizQuestion(id: "g1v2u2-q2", unitID: "g1v2u2", stem: "13 - 5 = ？", options: ["7", "8", "9"], answerIndex: 1, visualNote: "破十法动画", difficulty: 3),
        QuizQuestion(id: "g1v2u2-q3", unitID: "g1v2u2", stem: "算 12 - 9，先算 10 - 9 = 1，再算 1 加几？", options: ["2", "3", "1"], answerIndex: 0, visualNote: "破十两步分步高亮", difficulty: 3),
        QuizQuestion(id: "g1v2u3-q1", unitID: "g1v2u3", stem: "把红色球和蓝色球分开，是按什么分类？", options: ["颜色", "大小", "形状"], answerIndex: 0, visualNote: "两种不一样的球拖进两个筐", difficulty: 2),
        QuizQuestion(id: "g1v2u3-q2", unitID: "g1v2u3", stem: "统计表里苹果 4 个、香蕉 3 个，哪种多？", options: ["苹果", "香蕉", "一样多"], answerIndex: 0, visualNote: "统计表两根柱条对比", difficulty: 2),
        QuizQuestion(id: "g1v2u3-q3", unitID: "g1v2u3", stem: "把三角形、圆、正方形分堆，是按什么分？", options: ["形状", "颜色", "大小"], answerIndex: 0, visualNote: "几种图形分开放进筐里", difficulty: 2),
        QuizQuestion(id: "g1v2u4-q1", unitID: "g1v2u4", stem: "45 里面有几个十和几个一？", options: ["4 个十 5 个一", "5 个十 4 个一", "45 个一"], answerIndex: 0, visualNote: "数位盘的十位和个位上放着圆片", difficulty: 2),
        QuizQuestion(id: "g1v2u4-q2", unitID: "g1v2u4", stem: "比 54 大 1 的数是几？", options: ["53", "55", "56"], answerIndex: 1, visualNote: "百数板上 54 的右边一格", difficulty: 2),
        QuizQuestion(id: "g1v2u4-q3", unitID: "g1v2u4", stem: "从 30 开始十个十个地数，下一个是？", options: ["31", "40", "50"], answerIndex: 1, visualNote: "数轴每次跳 10 格", difficulty: 2),
        QuizQuestion(id: "g1v2u5-q1", unitID: "g1v2u5", stem: "1 元等于几角？", options: ["10", "100", "5"], answerIndex: 0, visualNote: "1 元纸币换成若干枚 1 角硬币", difficulty: 3),
        QuizQuestion(id: "g1v2u5-q2", unitID: "g1v2u5", stem: "3 元 5 角是几角？", options: ["35 角", "53 角", "305 角"], answerIndex: 0, visualNote: "钱币拖拽换算", difficulty: 3),
        QuizQuestion(id: "g1v2u5-q3", unitID: "g1v2u5", stem: "买东西 2 元，付了 5 元，找回几元？", options: ["2", "3", "4"], answerIndex: 1, visualNote: "收银台找零动画", difficulty: 3),
        QuizQuestion(id: "g1v2u6-q1", unitID: "g1v2u6", stem: "34 + 20 = ？", options: ["54", "44", "56"], answerIndex: 0, visualNote: "数轴从 34 向右跳 2 格（每格 10）", difficulty: 2),
        QuizQuestion(id: "g1v2u6-q2", unitID: "g1v2u6", stem: "56 - 4 = ？", options: ["52", "54", "60"], answerIndex: 0, visualNote: "数轴从 56 向左退 4 格", difficulty: 2),
        QuizQuestion(id: "g1v2u6-q3", unitID: "g1v2u6", stem: "30 + 40 = ？", options: ["60", "70", "80"], answerIndex: 1, visualNote: "三捆小棒加四捆小棒", difficulty: 2),
        QuizQuestion(id: "g1v2u7-q1", unitID: "g1v2u7", stem: "2、4、6、8、__ 后面是几？", options: ["9", "10", "12"], answerIndex: 1, visualNote: "数列卡片，最后一格空白", difficulty: 3),
        QuizQuestion(id: "g1v2u7-q2", unitID: "g1v2u7", stem: "○△○△○ 后面应该是什么图形？", options: ["○", "△", "□"], answerIndex: 1, visualNote: "图形序列卡片，末尾空白", difficulty: 3),
        QuizQuestion(id: "g1v2u7-q3", unitID: "g1v2u7", stem: "1、3、5、7、__ 后面是几？", options: ["8", "9", "10"], answerIndex: 1, visualNote: "递增数列卡片", difficulty: 3),
        QuizQuestion(id: "g1v2u8-q1", unitID: "g1v2u8", stem: "用 3 个圆片在十位和个位摆数，最大是几？", options: ["30", "21", "12"], answerIndex: 0, visualNote: "圆片拖到十位、个位格子里", difficulty: 2),
        QuizQuestion(id: "g1v2u8-q2", unitID: "g1v2u8", stem: "摆出 12 时，十位用了几个圆片？", options: ["1", "2", "3"], answerIndex: 0, visualNote: "数位格实时显示圆片数", difficulty: 2),
        QuizQuestion(id: "g1v2u8-q3", unitID: "g1v2u8", stem: "用 2 个圆片一共能摆出几种不同的数？", options: ["2 种", "3 种", "4 种"], answerIndex: 1, visualNote: "尝试摆数，已摆出的自动登记", difficulty: 2),
        QuizQuestion(id: "g2v1u1-q1", unitID: "g2v1u1", stem: "1 米等于几厘米？", options: ["10", "100", "1000"], answerIndex: 1, visualNote: "米尺刻度逐段高亮", difficulty: 2),
        QuizQuestion(id: "g2v1u1-q2", unitID: "g2v1u1", stem: "量课本长度用什么单位？", options: ["厘米", "千米", "吨"], answerIndex: 0, visualNote: "尺子测量课本动画", difficulty: 2),
        QuizQuestion(id: "g2v1u1-q3", unitID: "g2v1u1", stem: "线段有几个端点？", options: ["1 个", "2 个", "0 个"], answerIndex: 1, visualNote: "线段两端点闪烁标记", difficulty: 2),
        QuizQuestion(id: "g2v1u2-q1", unitID: "g2v1u2", stem: "36 + 28 = ？", options: ["54", "64", "66"], answerIndex: 1, visualNote: "竖式进位演示", difficulty: 3),
        QuizQuestion(id: "g2v1u2-q2", unitID: "g2v1u2", stem: "52 - 27 = ？", options: ["25", "35", "29"], answerIndex: 0, visualNote: "竖式退位演示", difficulty: 3),
        QuizQuestion(id: "g2v1u2-q3", unitID: "g2v1u2", stem: "笔算加法时，个位满十要怎么办？", options: ["向十位进 1", "直接写 10", "减掉 1"], answerIndex: 0, visualNote: "竖式进位标记动画", difficulty: 3),
        QuizQuestion(id: "g2v1u3-q1", unitID: "g2v1u3", stem: "一个角有几个顶点？", options: ["1 个", "2 个", "3 个"], answerIndex: 0, visualNote: "角的三要素高亮，顶点闪烁", difficulty: 2),
        QuizQuestion(id: "g2v1u3-q2", unitID: "g2v1u3", stem: "比直角小的角叫什么角？", options: ["锐角", "钝角", "直角"], answerIndex: 0, visualNote: "三种角与三角尺直角对照", difficulty: 2),
        QuizQuestion(id: "g2v1u3-q3", unitID: "g2v1u3", stem: "长方形的四个角都是什么角？", options: ["直角", "锐角", "钝角"], answerIndex: 0, visualNote: "长方形四角逐个用三角尺比对", difficulty: 2),
        QuizQuestion(id: "g2v1u4-q1", unitID: "g2v1u4", stem: "3 × 4 = ？", options: ["7", "12", "34"], answerIndex: 1, visualNote: "3 行 4 列阵列逐行点亮", difficulty: 2),
        QuizQuestion(id: "g2v1u4-q2", unitID: "g2v1u4", stem: "4 × 3 表示什么？", options: ["3 个 4 相加", "4 个 4 相加", "3 加 4"], answerIndex: 0, visualNote: "阵列图改成一组一组来看", difficulty: 2),
        QuizQuestion(id: "g2v1u4-q3", unitID: "g2v1u4", stem: "5 × 6 = ？", options: ["11", "30", "25"], answerIndex: 1, visualNote: "5 行 6 列阵列", difficulty: 2),
        QuizQuestion(id: "g2v1u5-q1", unitID: "g2v1u5", stem: "从正面和侧面看同一个水杯，形状一样吗？", options: ["一样", "不一样", "有时一样"], answerIndex: 1, visualNote: "水杯 3D 旋转，两个视角对照", difficulty: 1),
        QuizQuestion(id: "g2v1u5-q2", unitID: "g2v1u5", stem: "从上面看一个球，看到什么形状？", options: ["圆", "正方形", "三角形"], answerIndex: 0, visualNote: "球体从上方俯视", difficulty: 1),
        QuizQuestion(id: "g2v1u5-q3", unitID: "g2v1u5", stem: "从不同位置看长方体，最多能同时看到几个面？", options: ["1 个", "2 个", "3 个"], answerIndex: 2, visualNote: "长方体转动，看同时能看到几面", difficulty: 1),
        QuizQuestion(id: "g2v1u6-q1", unitID: "g2v1u6", stem: "7 × 8 = ？", options: ["48", "56", "64"], answerIndex: 1, visualNote: "阵列 + 口诀卡", difficulty: 2),
        QuizQuestion(id: "g2v1u6-q2", unitID: "g2v1u6", stem: "9 × 9 = ？", options: ["72", "81", "99"], answerIndex: 1, visualNote: "9 行 9 列阵列", difficulty: 2),
        QuizQuestion(id: "g2v1u6-q3", unitID: "g2v1u6", stem: "6 × 7 + 6 可以看成？", options: ["6 × 8", "6 × 7", "7 × 7"], answerIndex: 0, visualNote: "阵列多出一行，和原来的行合在一起", difficulty: 2),
        QuizQuestion(id: "g2v1u7-q1", unitID: "g2v1u7", stem: "分针走一大格是几分钟？", options: ["1 分钟", "5 分钟", "10 分钟"], answerIndex: 1, visualNote: "钟面分针逐格移动并计数", difficulty: 3),
        QuizQuestion(id: "g2v1u7-q2", unitID: "g2v1u7", stem: "时针走一大格是几小时？", options: ["1 小时", "5 小时", "12 小时"], answerIndex: 0, visualNote: "时针移动动画", difficulty: 3),
        QuizQuestion(id: "g2v1u7-q3", unitID: "g2v1u7", stem: "8:35 时，分针指向数字几？", options: ["7", "6", "8"], answerIndex: 0, visualNote: "钟面 35 分位置高亮", difficulty: 3),
        QuizQuestion(id: "g2v1u8-q1", unitID: "g2v1u8", stem: "用 1、2 两个数字能组成几个不同的两位数？", options: ["2 个", "3 个", "4 个"], answerIndex: 0, visualNote: "12、21 逐张出现", difficulty: 4),
        QuizQuestion(id: "g2v1u8-q2", unitID: "g2v1u8", stem: "用 1、2、3 能组成几个不同的两位数？", options: ["6 个", "3 个", "9 个"], answerIndex: 0, visualNote: "穷举登记表逐项打勾", difficulty: 4),
        QuizQuestion(id: "g2v1u8-q3", unitID: "g2v1u8", stem: "上衣 2 件、裤子 3 条，一共有几种穿法？", options: ["5 种", "6 种", "8 种"], answerIndex: 1, visualNote: "搭配连线图", difficulty: 4),
        QuizQuestion(id: "g2v1u9-q1", unitID: "g2v1u9", stem: "你的手掌宽大约几厘米？", options: ["1 厘米", "6 厘米", "20 厘米"], answerIndex: 1, visualNote: "手掌与尺子对照，先猜后量", difficulty: 2),
        QuizQuestion(id: "g2v1u9-q2", unitID: "g2v1u9", stem: "课桌高大约是多少？", options: ["7 厘米", "70 厘米", "7 米"], answerIndex: 1, visualNote: "课桌与身高对比图", difficulty: 2),
        QuizQuestion(id: "g2v1u9-q3", unitID: "g2v1u9", stem: "1 米大约相当于几个手掌宽？", options: ["2 个", "15 个", "100 个"], answerIndex: 1, visualNote: "手掌沿米尺排列计数", difficulty: 2),
        QuizQuestion(id: "g2v2u1-q1", unitID: "g2v2u1", stem: "调查全班喜欢的运动，第一步做什么？", options: ["收集数据", "画统计图", "写结论"], answerIndex: 0, visualNote: "流程图逐步骤点亮", difficulty: 2),
        QuizQuestion(id: "g2v2u1-q2", unitID: "g2v2u1", stem: "统计表里男生 12 人、女生 10 人，一共几人？", options: ["22 人", "2 人", "12 人"], answerIndex: 0, visualNote: "两栏相加动画", difficulty: 2),
        QuizQuestion(id: "g2v2u1-q3", unitID: "g2v2u1", stem: "条形统计图越高表示数量？", options: ["越多", "越少", "不变"], answerIndex: 0, visualNote: "柱条随数据升降", difficulty: 2),
        QuizQuestion(id: "g2v2u2-q1", unitID: "g2v2u2", stem: "12 ÷ 3 = ？", options: ["3", "4", "6"], answerIndex: 1, visualNote: "12 个苹果分 3 盘动画", difficulty: 2),
        QuizQuestion(id: "g2v2u2-q2", unitID: "g2v2u2", stem: "把 10 个苹果平均分给 2 人，每人几个？", options: ["5 个", "2 个", "8 个"], answerIndex: 0, visualNote: "逐个分配到两人手中", difficulty: 2),
        QuizQuestion(id: "g2v2u2-q3", unitID: "g2v2u2", stem: "18 ÷ 6，每份是多少？", options: ["6 个", "3 个", "18 个"], answerIndex: 1, visualNote: "18 个物体平均分一分", difficulty: 2),
        QuizQuestion(id: "g2v2u3-q1", unitID: "g2v2u3", stem: "蝴蝶左右两边一样，它是什么图形？", options: ["轴对称图形", "圆形", "三角形"], answerIndex: 0, visualNote: "左右对折动画完全重合", difficulty: 2),
        QuizQuestion(id: "g2v2u3-q2", unitID: "g2v2u3", stem: "电梯上下运动是什么现象？", options: ["平移", "旋转", "对称"], answerIndex: 0, visualNote: "电梯上下移动轨迹", difficulty: 2),
        QuizQuestion(id: "g2v2u3-q3", unitID: "g2v2u3", stem: "风车转动是什么现象？", options: ["旋转", "平移", "对称"], answerIndex: 0, visualNote: "风车绕轴转动动画", difficulty: 2),
        QuizQuestion(id: "g2v2u4-q1", unitID: "g2v2u4", stem: "56 ÷ 8 = ？", options: ["6", "7", "8"], answerIndex: 1, visualNote: "56 个物体分 8 组", difficulty: 2),
        QuizQuestion(id: "g2v2u4-q2", unitID: "g2v2u4", stem: "63 ÷ 9 = ？", options: ["7", "8", "9"], answerIndex: 0, visualNote: "9 的口诀求商", difficulty: 2),
        QuizQuestion(id: "g2v2u4-q3", unitID: "g2v2u4", stem: "42 颗糖，每 6 颗装一袋，能装几袋？", options: ["6 袋", "7 袋", "8 袋"], answerIndex: 1, visualNote: "每 6 颗圈成一袋并计数", difficulty: 2),
        QuizQuestion(id: "g2v2u5-q1", unitID: "g2v2u5", stem: "12 + 3 × 4 = ？", options: ["60", "24", "15"], answerIndex: 1, visualNote: "先算乘法再算加法，分步高亮", difficulty: 3),
        QuizQuestion(id: "g2v2u5-q2", unitID: "g2v2u5", stem: "(12 + 3) × 4 = ？", options: ["15", "60", "24"], answerIndex: 1, visualNote: "括号优先，分步高亮", difficulty: 3),
        QuizQuestion(id: "g2v2u5-q3", unitID: "g2v2u5", stem: "算式里有括号，先算什么？", options: ["括号里的", "乘法", "从左到右"], answerIndex: 0, visualNote: "运算顺序规则卡", difficulty: 3),
        QuizQuestion(id: "g2v2u6-q1", unitID: "g2v2u6", stem: "17 ÷ 5 商几余几？", options: ["3 余 2", "2 余 7", "4 余 1"], answerIndex: 0, visualNote: "17 个分成若干堆，剩下的单独高亮", difficulty: 3),
        QuizQuestion(id: "g2v2u6-q2", unitID: "g2v2u6", stem: "余数必须比除数？", options: ["小", "大", "相等"], answerIndex: 0, visualNote: "余数与除数对比标记", difficulty: 3),
        QuizQuestion(id: "g2v2u6-q3", unitID: "g2v2u6", stem: "22 ÷ 4 的余数是几？", options: ["2", "4", "6"], answerIndex: 0, visualNote: "22 个按每堆同样多来分，剩下的单独放", difficulty: 3),
        QuizQuestion(id: "g2v2u7-q1", unitID: "g2v2u7", stem: "3250 读作？", options: ["三千二百五十", "三千二百零五十", "三千零二百五十"], answerIndex: 0, visualNote: "数位盘逐位朗读", difficulty: 2),
        QuizQuestion(id: "g2v2u7-q2", unitID: "g2v2u7", stem: "比较 4050 和 4500，哪个大？", options: ["4050", "4500", "一样大"], answerIndex: 1, visualNote: "数位逐位比较高亮", difficulty: 2),
        QuizQuestion(id: "g2v2u7-q3", unitID: "g2v2u7", stem: "999 再加 1 是多少？", options: ["1000", "1001", "990"], answerIndex: 0, visualNote: "计数器满位进一动画", difficulty: 2),
        QuizQuestion(id: "g2v2u8-q1", unitID: "g2v2u8", stem: "1 千克等于几克？", options: ["100 克", "1000 克", "10 克"], answerIndex: 1, visualNote: "1 千克砝码和克砝码放在一起对照", difficulty: 2),
        QuizQuestion(id: "g2v2u8-q2", unitID: "g2v2u8", stem: "一个鸡蛋大约重多少？", options: ["50 克", "500 克", "5 千克"], answerIndex: 0, visualNote: "鸡蛋放上天平", difficulty: 2),
        QuizQuestion(id: "g2v2u8-q3", unitID: "g2v2u8", stem: "称体重用什么单位？", options: ["千克", "克", "米"], answerIndex: 0, visualNote: "体重秤上标着重量单位", difficulty: 2),
        QuizQuestion(id: "g2v2u9-q1", unitID: "g2v2u9", stem: "小红不是第一名，小明是第二名，小红第几名？", options: ["第一名", "第二名", "第三名"], answerIndex: 2, visualNote: "三人名次推理盘", difficulty: 4),
        QuizQuestion(id: "g2v2u9-q2", unitID: "g2v2u9", stem: "A 盒不装糖、不装笔，A 盒装什么？", options: ["书", "糖", "笔"], answerIndex: 0, visualNote: "三个盒子排除法划选项", difficulty: 4),
        QuizQuestion(id: "g2v2u9-q3", unitID: "g2v2u9", stem: "甲比乙高，乙比丙高，谁最矮？", options: ["甲", "乙", "丙"], answerIndex: 2, visualNote: "三人身高对比条", difficulty: 4),
        QuizQuestion(id: "g2v2u10-q1", unitID: "g2v2u10", stem: "10 个圆片平均分 5 组，每组几个？", options: ["2 个", "5 个", "10 个"], answerIndex: 0, visualNote: "圆片分组动画", difficulty: 3),
        QuizQuestion(id: "g2v2u10-q2", unitID: "g2v2u10", stem: "用平移和对称设计图案，第一步做什么？", options: ["想好对称轴", "随便画", "先涂色"], answerIndex: 0, visualNote: "设计画板步骤引导", difficulty: 3),
        QuizQuestion(id: "g2v2u10-q3", unitID: "g2v2u10", stem: "设计出的图案左右一样，用到了什么？", options: ["对称", "旋转", "缩放"], answerIndex: 0, visualNote: "左右对折验证", difficulty: 3),
        QuizQuestion(id: "g3v1u1-q1", unitID: "g3v1u1", stem: "1 分等于几秒？", options: ["30 秒", "60 秒", "100 秒"], answerIndex: 1, visualNote: "秒针走一圈动画", difficulty: 3),
        QuizQuestion(id: "g3v1u1-q2", unitID: "g3v1u1", stem: "从 8:20 到 8:50 经过了多久？", options: ["20 分钟", "30 分钟", "50 分钟"], answerIndex: 1, visualNote: "时间轴插两面旗读跨度", difficulty: 3),
        QuizQuestion(id: "g3v1u1-q3", unitID: "g3v1u1", stem: "90 秒等于几分几秒？", options: ["1 分 30 秒", "9 分", "1 分 9 秒"], answerIndex: 0, visualNote: "秒数拆成整分与余秒", difficulty: 3),
        QuizQuestion(id: "g3v1u2-q1", unitID: "g3v1u2", stem: "398 + 203 大约等于多少？", options: ["500", "600", "700"], answerIndex: 1, visualNote: "两个数圆整到百位再相加", difficulty: 2),
        QuizQuestion(id: "g3v1u2-q2", unitID: "g3v1u2", stem: "720 - 180 = ？", options: ["540", "640", "560"], answerIndex: 0, visualNote: "数轴跳跃", difficulty: 2),
        QuizQuestion(id: "g3v1u2-q3", unitID: "g3v1u2", stem: "450 + 260 = ？", options: ["610", "710", "690"], answerIndex: 1, visualNote: "竖式口算演示", difficulty: 2),
        QuizQuestion(id: "g3v1u3-q1", unitID: "g3v1u3", stem: "1 千米等于几米？", options: ["100 米", "1000 米", "10000 米"], answerIndex: 1, visualNote: "千米尺逐段展开", difficulty: 2),
        QuizQuestion(id: "g3v1u3-q2", unitID: "g3v1u3", stem: "1 吨等于几千克？", options: ["100 千克", "1000 千克", "10 千克"], answerIndex: 1, visualNote: "吨与千克砝码对照", difficulty: 2),
        QuizQuestion(id: "g3v1u3-q3", unitID: "g3v1u3", stem: "一枚硬币的厚度约是 2？", options: ["毫米", "厘米", "米"], answerIndex: 0, visualNote: "硬币与刻度尺对照", difficulty: 2),
        QuizQuestion(id: "g3v1u4-q1", unitID: "g3v1u4", stem: "456 + 389 = ？", options: ["745", "835", "845"], answerIndex: 2, visualNote: "竖式进位", difficulty: 3),
        QuizQuestion(id: "g3v1u4-q2", unitID: "g3v1u4", stem: "800 - 367 = ？", options: ["433", "533", "467"], answerIndex: 0, visualNote: "竖式退位", difficulty: 3),
        QuizQuestion(id: "g3v1u4-q3", unitID: "g3v1u4", stem: "验算加法可以用什么方法？", options: ["和减去一个加数", "再加一次", "不能验算"], answerIndex: 0, visualNote: "验算双栏对照", difficulty: 3),
        QuizQuestion(id: "g3v1u5-q1", unitID: "g3v1u5", stem: "6 是 2 的几倍？", options: ["3 倍", "4 倍", "12 倍"], answerIndex: 0, visualNote: "两排条形放在一起比一比", difficulty: 3),
        QuizQuestion(id: "g3v1u5-q2", unitID: "g3v1u5", stem: "4 的 3 倍是多少？", options: ["7", "12", "43"], answerIndex: 1, visualNote: "3 组每组 4 个合并", difficulty: 3),
        QuizQuestion(id: "g3v1u5-q3", unitID: "g3v1u5", stem: "红花 3 朵、黄花 9 朵，黄花是红花的几倍？", options: ["3 倍", "6 倍", "9 倍"], answerIndex: 0, visualNote: "花丛分组圈画", difficulty: 3),
        QuizQuestion(id: "g3v1u6-q1", unitID: "g3v1u6", stem: "213 × 4 = ？", options: ["842", "852", "822"], answerIndex: 1, visualNote: "竖式逐位相乘 + 进位", difficulty: 3),
        QuizQuestion(id: "g3v1u6-q2", unitID: "g3v1u6", stem: "25 × 8 = ？", options: ["200", "160", "250"], answerIndex: 0, visualNote: "拆成 25×4×2", difficulty: 3),
        QuizQuestion(id: "g3v1u6-q3", unitID: "g3v1u6", stem: "0 × 7 = ？", options: ["0", "7", "1"], answerIndex: 0, visualNote: "7 组空盘子动画", difficulty: 3),
        QuizQuestion(id: "g3v1u7-q1", unitID: "g3v1u7", stem: "身份证号码一共有几位？", options: ["15 位", "18 位", "20 位"], answerIndex: 1, visualNote: "身份证模型分段高亮", difficulty: 3),
        QuizQuestion(id: "g3v1u7-q2", unitID: "g3v1u7", stem: "邮政编码前两位表示什么？", options: ["省（地区）", "街道", "门牌号"], answerIndex: 0, visualNote: "邮编分段解读", difficulty: 3),
        QuizQuestion(id: "g3v1u7-q3", unitID: "g3v1u7", stem: "编码的作用是什么？", options: ["方便识别和查找", "好看", "没有用处"], answerIndex: 0, visualNote: "扫描枪扫描编码动画", difficulty: 3),
        QuizQuestion(id: "g3v1u8-q1", unitID: "g3v1u8", stem: "长 5 厘米、宽 3 厘米的长方形，周长是多少？", options: ["8 厘米", "16 厘米", "15 厘米"], answerIndex: 1, visualNote: "沿边铺满四条边并统计", difficulty: 3),
        QuizQuestion(id: "g3v1u8-q2", unitID: "g3v1u8", stem: "边长 4 厘米的正方形，周长是多少？", options: ["8 厘米", "12 厘米", "16 厘米"], answerIndex: 2, visualNote: "四条边逐条高亮计数", difficulty: 3),
        QuizQuestion(id: "g3v1u8-q3", unitID: "g3v1u8", stem: "长方形的对边有什么特点？", options: ["相等", "不相等", "互相垂直"], answerIndex: 0, visualNote: "对边用同色标记", difficulty: 3),
        QuizQuestion(id: "g3v1u9-q1", unitID: "g3v1u9", stem: "把一个饼平均分成 4 份，一份是几分之几？", options: ["四分之一", "二分之一", "四分之四"], answerIndex: 0, visualNote: "饼切 4 份，取 1 份", difficulty: 3),
        QuizQuestion(id: "g3v1u9-q2", unitID: "g3v1u9", stem: "二分之一和五分之一哪个大？", options: ["二分之一", "五分之一", "一样大"], answerIndex: 0, visualNote: "两条分数条同长对比", difficulty: 3),
        QuizQuestion(id: "g3v1u9-q3", unitID: "g3v1u9", stem: "2/5 + 1/5 = ？", options: ["3/5", "3/10", "1/5"], answerIndex: 0, visualNote: "同分母分数条拼接", difficulty: 3),
        QuizQuestion(id: "g3v1u10-q1", unitID: "g3v1u10", stem: "20 人中会游泳 12 人、会骑车 10 人、都会 5 人，至少会一样的几人？", options: ["22 人", "17 人", "27 人"], answerIndex: 1, visualNote: "两个圆环重叠，交集 5", difficulty: 4),
        QuizQuestion(id: "g3v1u10-q2", unitID: "g3v1u10", stem: "只参加 A 的 8 人、只参加 B 的 6 人、都参加 4 人，一共几人？", options: ["18 人", "14 人", "10 人"], answerIndex: 0, visualNote: "两圈相加动画", difficulty: 4),
        QuizQuestion(id: "g3v1u10-q3", unitID: "g3v1u10", stem: "韦恩图两个圈重叠的部分表示什么？", options: ["都参加的", "只参加 A 的", "都不参加的"], answerIndex: 0, visualNote: "交集区高亮", difficulty: 4),
        QuizQuestion(id: "g3v2u1-q1", unitID: "g3v2u1", stem: "早晨太阳从哪个方向升起？", options: ["东", "西", "南"], answerIndex: 0, visualNote: "日出方位罗盘", difficulty: 2),
        QuizQuestion(id: "g3v2u1-q2", unitID: "g3v2u1", stem: "地图上一般上北下南，左边是哪个方向？", options: ["西", "东", "北"], answerIndex: 0, visualNote: "地图方向标注", difficulty: 2),
        QuizQuestion(id: "g3v2u1-q3", unitID: "g3v2u1", stem: "面对北方时，你的右边是哪个方向？", options: ["东", "西", "南"], answerIndex: 0, visualNote: "人物转身 + 罗盘", difficulty: 2),
        QuizQuestion(id: "g3v2u2-q1", unitID: "g3v2u2", stem: "84 ÷ 4 = ？", options: ["21", "24", "22"], answerIndex: 0, visualNote: "竖式除法逐位落下", difficulty: 3),
        QuizQuestion(id: "g3v2u2-q2", unitID: "g3v2u2", stem: "96 ÷ 8 = ？", options: ["12", "11", "13"], answerIndex: 0, visualNote: "竖式除法", difficulty: 3),
        QuizQuestion(id: "g3v2u2-q3", unitID: "g3v2u2", stem: "验算 96 ÷ 8 = 12，应该用什么？", options: ["12 × 8", "12 + 8", "96 × 8"], answerIndex: 0, visualNote: "验算双栏对照", difficulty: 3),
        QuizQuestion(id: "g3v2u3-q1", unitID: "g3v2u3", stem: "复式统计表可以同时表示几组数据？", options: ["1 组", "2 组及以上", "不能表示"], answerIndex: 1, visualNote: "双表并列展示", difficulty: 2),
        QuizQuestion(id: "g3v2u3-q2", unitID: "g3v2u3", stem: "表里三班 25 人、四班 28 人，一共几人？", options: ["53 人", "3 人", "52 人"], answerIndex: 0, visualNote: "两列相加动画", difficulty: 2),
        QuizQuestion(id: "g3v2u3-q3", unitID: "g3v2u3", stem: "比较两个班人数，应该看哪一列？", options: ["人数列", "班级列", "表头"], answerIndex: 0, visualNote: "列高亮", difficulty: 2),
        QuizQuestion(id: "g3v2u4-q1", unitID: "g3v2u4", stem: "23 × 14 = ？", options: ["322", "302", "312"], answerIndex: 0, visualNote: "四块矩形面积模型相加", difficulty: 3),
        QuizQuestion(id: "g3v2u4-q2", unitID: "g3v2u4", stem: "25 × 12 = ？", options: ["300", "250", "350"], answerIndex: 0, visualNote: "拆成 25×10 + 25×2", difficulty: 3),
        QuizQuestion(id: "g3v2u4-q3", unitID: "g3v2u4", stem: "21 × 19 大约等于多少？", options: ["400", "200", "600"], answerIndex: 0, visualNote: "估算圈选", difficulty: 3),
        QuizQuestion(id: "g3v2u5-q1", unitID: "g3v2u5", stem: "长 6 米、宽 4 米的长方形，面积是多少？", options: ["24 平方米", "20 平方米", "10 平方米"], answerIndex: 0, visualNote: "方格铺满计数", difficulty: 3),
        QuizQuestion(id: "g3v2u5-q2", unitID: "g3v2u5", stem: "1 平方分米等于几平方厘米？", options: ["10", "100", "1000"], answerIndex: 1, visualNote: "分米方格拆成厘米小格", difficulty: 3),
        QuizQuestion(id: "g3v2u5-q3", unitID: "g3v2u5", stem: "边长 5 厘米的正方形，面积是多少？", options: ["20 平方厘米", "25 平方厘米", "10 平方厘米"], answerIndex: 1, visualNote: "5×5 方格铺满", difficulty: 3),
        QuizQuestion(id: "g3v2u6-q1", unitID: "g3v2u6", stem: "2024 年是闰年，2 月有几天？", options: ["28 天", "29 天", "30 天"], answerIndex: 1, visualNote: "日历翻到 2 月", difficulty: 2),
        QuizQuestion(id: "g3v2u6-q2", unitID: "g3v2u6", stem: "下午 3 时用 24 时计时法怎么表示？", options: ["3 时", "15 时", "13 时"], answerIndex: 1, visualNote: "时钟 12 小时制 ↔ 24 小时制对照", difficulty: 2),
        QuizQuestion(id: "g3v2u6-q3", unitID: "g3v2u6", stem: "一年有几个大月（31 天）？", options: ["5 个", "6 个", "7 个"], answerIndex: 2, visualNote: "月份天数表高亮 31 天的月份", difficulty: 2),
        QuizQuestion(id: "g3v2u7-q1", unitID: "g3v2u7", stem: "一个月最多有几个星期天？", options: ["4 个", "5 个", "6 个"], answerIndex: 1, visualNote: "月历上数星期天", difficulty: 3),
        QuizQuestion(id: "g3v2u7-q2", unitID: "g3v2u7", stem: "6 月有几天？", options: ["30 天", "31 天", "28 天"], answerIndex: 0, visualNote: "月份卡片翻转", difficulty: 3),
        QuizQuestion(id: "g3v2u7-q3", unitID: "g3v2u7", stem: "日历上星期一到星期日循环出现，这是？", options: ["周期规律", "随机排列", "没有规律"], answerIndex: 0, visualNote: "日期序列滚动", difficulty: 3),
        QuizQuestion(id: "g3v2u8-q1", unitID: "g3v2u8", stem: "0.5 + 0.3 = ？", options: ["0.8", "0.7", "1.5"], answerIndex: 0, visualNote: "钱币：5 角 + 3 角", difficulty: 2),
        QuizQuestion(id: "g3v2u8-q2", unitID: "g3v2u8", stem: "0.7 和 0.5 哪个大？", options: ["0.7", "0.5", "一样大"], answerIndex: 0, visualNote: "两条小数条对比", difficulty: 2),
        QuizQuestion(id: "g3v2u8-q3", unitID: "g3v2u8", stem: "1 元 2 角写成小数是？", options: ["1.2 元", "12 元", "0.12 元"], answerIndex: 0, visualNote: "钱币与小数换算", difficulty: 2),
        QuizQuestion(id: "g3v2u9-q1", unitID: "g3v2u9", stem: "2 件上衣、3 条裤子，有几种搭配？", options: ["5 种", "6 种", "8 种"], answerIndex: 1, visualNote: "搭配连线穷举", difficulty: 4),
        QuizQuestion(id: "g3v2u9-q2", unitID: "g3v2u9", stem: "3 个人握手，每两人握一次，共几次？", options: ["3 次", "6 次", "9 次"], answerIndex: 0, visualNote: "三人连线图解", difficulty: 4),
        QuizQuestion(id: "g3v2u9-q3", unitID: "g3v2u9", stem: "从 4 个景点中选 2 个游览，有几种选法？", options: ["6 种", "8 种", "4 种"], answerIndex: 0, visualNote: "景点连线穷举登记", difficulty: 4),
        QuizQuestion(id: "g4v1u1-q1", unitID: "g4v1u1", stem: "3050000 读作？", options: ["三百零五万", "三千零五十万", "三百五十万"], answerIndex: 0, visualNote: "数位盘逐位朗读", difficulty: 2),
        QuizQuestion(id: "g4v1u1-q2", unitID: "g4v1u1", stem: "由 4 个千万、3 个万组成的数是？", options: ["40030000", "4030000", "43000000"], answerIndex: 0, visualNote: "数位卡拼装", difficulty: 2),
        QuizQuestion(id: "g4v1u1-q3", unitID: "g4v1u1", stem: "8000000 改写成用万作单位是？", options: ["800 万", "8 万", "80 万"], answerIndex: 0, visualNote: "四位分组高亮", difficulty: 2),
        QuizQuestion(id: "g4v1u2-q1", unitID: "g4v1u2", stem: "1 亿里面有几个万？", options: ["100 个", "1000 个", "10000 个"], answerIndex: 2, visualNote: "万与亿的数位阶梯", difficulty: 3),
        QuizQuestion(id: "g4v1u2-q2", unitID: "g4v1u2", stem: "1 亿张纸叠起来大约有多高？", options: ["几十米", "一万米左右", "几毫米"], answerIndex: 1, visualNote: "叠纸翻倍模拟，对比楼高", difficulty: 3),
        QuizQuestion(id: "g4v1u2-q3", unitID: "g4v1u2", stem: "1 亿里面有几个 100？", options: ["100 万个", "10 万个", "1000 个"], answerIndex: 0, visualNote: "百、万、亿阶梯换算", difficulty: 3),
        QuizQuestion(id: "g4v1u3-q1", unitID: "g4v1u3", stem: "1 公顷等于几平方米？", options: ["100", "10000", "1000"], answerIndex: 1, visualNote: "公顷方格拆成米方格", difficulty: 2),
        QuizQuestion(id: "g4v1u3-q2", unitID: "g4v1u3", stem: "1 平方千米等于几公顷？", options: ["100 公顷", "10 公顷", "1000 公顷"], answerIndex: 0, visualNote: "平方千米方格铺满若干个公顷", difficulty: 2),
        QuizQuestion(id: "g4v1u3-q3", unitID: "g4v1u3", stem: "一个足球场的面积约是 1？", options: ["公顷", "平方米", "平方千米"], answerIndex: 0, visualNote: "足球场与标准面积对照", difficulty: 2),
        QuizQuestion(id: "g4v1u4-q1", unitID: "g4v1u4", stem: "一个直角是多少度？", options: ["45 度", "90 度", "180 度"], answerIndex: 1, visualNote: "量角器读数", difficulty: 3),
        QuizQuestion(id: "g4v1u4-q2", unitID: "g4v1u4", stem: "量角时，量角器中心要对准角的？", options: ["顶点", "一条边", "任意位置"], answerIndex: 0, visualNote: "量角器拖到角上，中心点高亮", difficulty: 3),
        QuizQuestion(id: "g4v1u4-q3", unitID: "g4v1u4", stem: "大于 90 度小于 180 度的角叫什么角？", options: ["钝角", "锐角", "直角"], answerIndex: 0, visualNote: "三种角与量角器对照", difficulty: 3),
        QuizQuestion(id: "g4v1u5-q1", unitID: "g4v1u5", stem: "145 × 32 = ？", options: ["4640", "4340", "4560"], answerIndex: 0, visualNote: "竖式逐位相乘", difficulty: 3),
        QuizQuestion(id: "g4v1u5-q2", unitID: "g4v1u5", stem: "一个因数不变，另一个因数乘 2，积会？", options: ["不变", "乘 2", "除以 2"], answerIndex: 1, visualNote: "积的变化规律演示", difficulty: 3),
        QuizQuestion(id: "g4v1u5-q3", unitID: "g4v1u5", stem: "25 × 16 = ？", options: ["400", "390", "415"], answerIndex: 0, visualNote: "拆成 25×4×4", difficulty: 3),
        QuizQuestion(id: "g4v1u6-q1", unitID: "g4v1u6", stem: "平行四边形的对边有什么特点？", options: ["互相平行", "一定相交", "互相垂直"], answerIndex: 0, visualNote: "对边延长线永不相交动画", difficulty: 3),
        QuizQuestion(id: "g4v1u6-q2", unitID: "g4v1u6", stem: "只有一组对边平行的四边形叫什么？", options: ["梯形", "平行四边形", "长方形"], answerIndex: 0, visualNote: "四类四边形分类树", difficulty: 3),
        QuizQuestion(id: "g4v1u6-q3", unitID: "g4v1u6", stem: "从平行四边形一条边上一点向对边画垂线，这条垂线是它的？", options: ["高", "底", "斜边"], answerIndex: 0, visualNote: "画高动画 + 直角标记", difficulty: 3),
        QuizQuestion(id: "g4v1u7-q1", unitID: "g4v1u7", stem: "320 ÷ 48，商是几？", options: ["6", "7", "8"], answerIndex: 0, visualNote: "用接近的整十数试商", difficulty: 4),
        QuizQuestion(id: "g4v1u7-q2", unitID: "g4v1u7", stem: "试商时，除数 48 可以先看成多少？", options: ["50", "40", "60"], answerIndex: 0, visualNote: "试商步骤高亮", difficulty: 4),
        QuizQuestion(id: "g4v1u7-q3", unitID: "g4v1u7", stem: "630 ÷ 70 = ？", options: ["9", "8", "90"], answerIndex: 0, visualNote: "同时去掉一个零简算", difficulty: 4),
        QuizQuestion(id: "g4v1u8-q1", unitID: "g4v1u8", stem: "一格代表 5 人，3 格代表几人？", options: ["3 人", "5 人", "15 人"], answerIndex: 2, visualNote: "条形图逐格计数", difficulty: 2),
        QuizQuestion(id: "g4v1u8-q2", unitID: "g4v1u8", stem: "条形统计图能直接看出什么？", options: ["数量多少", "变化趋势", "百分比"], answerIndex: 0, visualNote: "柱条高度对比", difficulty: 2),
        QuizQuestion(id: "g4v1u8-q3", unitID: "g4v1u8", stem: "数据是 20 人，一格代表 5 人，要画几格？", options: ["4 格", "5 格", "20 格"], answerIndex: 0, visualNote: "柱条逐格生成", difficulty: 2),
        QuizQuestion(id: "g4v1u9-q1", unitID: "g4v1u9", stem: "锅一次放 2 张饼，每面 3 分钟，烙 3 张最少几分钟？", options: ["6 分钟", "9 分钟", "12 分钟"], answerIndex: 1, visualNote: "时间轴排程演示", difficulty: 4),
        QuizQuestion(id: "g4v1u9-q2", unitID: "g4v1u9", stem: "烧水 8 分钟、洗杯子 2 分钟、接水 1 分钟，最少几分钟？", options: ["11 分钟", "8 分钟", "9 分钟"], answerIndex: 2, visualNote: "任务并行时间轴", difficulty: 4),
        QuizQuestion(id: "g4v1u9-q3", unitID: "g4v1u9", stem: "合理安排时间的关键是什么？", options: ["能同时做的事一起做", "慢慢做", "按顺序做"], answerIndex: 0, visualNote: "并行/串行时间轴对比", difficulty: 4),
        QuizQuestion(id: "g4v2u1-q1", unitID: "g4v2u1", stem: "36 + 4 × 5 = ？", options: ["56", "200", "40"], answerIndex: 0, visualNote: "先乘后加，分步高亮", difficulty: 3),
        QuizQuestion(id: "g4v2u1-q2", unitID: "g4v2u1", stem: "(36 + 4) × 5 = ？", options: ["200", "56", "40"], answerIndex: 0, visualNote: "括号优先，分步高亮", difficulty: 3),
        QuizQuestion(id: "g4v2u1-q3", unitID: "g4v2u1", stem: "0 除以任何不是 0 的数，结果都是？", options: ["0", "1", "原数"], answerIndex: 0, visualNote: "除法规则卡", difficulty: 3),
        QuizQuestion(id: "g4v2u2-q1", unitID: "g4v2u2", stem: "从上面看一个圆柱，看到的是什么？", options: ["圆", "长方形", "三角形"], answerIndex: 0, visualNote: "圆柱三视图对照", difficulty: 2),
        QuizQuestion(id: "g4v2u2-q2", unitID: "g4v2u2", stem: "三个小正方体排成一排，从正面看到什么？", options: ["三个正方形横排", "一个正方形", "两个正方形"], answerIndex: 0, visualNote: "3D 积木 + 正视图", difficulty: 2),
        QuizQuestion(id: "g4v2u2-q3", unitID: "g4v2u2", stem: "从不同方向观察同一物体，看到的形状？", options: ["可能不同", "一定相同", "无法判断"], answerIndex: 0, visualNote: "旋转视角实时对比", difficulty: 2),
        QuizQuestion(id: "g4v2u3-q1", unitID: "g4v2u3", stem: "25 × 4 × 8 用结合律应该先算？", options: ["25 × 4", "4 × 8", "25 × 8"], answerIndex: 0, visualNote: "配对凑整高亮", difficulty: 4),
        QuizQuestion(id: "g4v2u3-q2", unitID: "g4v2u3", stem: "99 × 5 用分配律可以写成？", options: ["100 × 5 - 5", "100 × 5 + 5", "99 × 5 + 1"], answerIndex: 0, visualNote: "拆成整百再减", difficulty: 4),
        QuizQuestion(id: "g4v2u3-q3", unitID: "g4v2u3", stem: "加法交换律：a + b = ？", options: ["b + a", "ab", "a - b"], answerIndex: 0, visualNote: "两个数互换位置动画", difficulty: 4),
        QuizQuestion(id: "g4v2u4-q1", unitID: "g4v2u4", stem: "3.05 读作？", options: ["三点零五", "三点五", "零三点五"], answerIndex: 0, visualNote: "小数点逐位朗读", difficulty: 3),
        QuizQuestion(id: "g4v2u4-q2", unitID: "g4v2u4", stem: "0.3 和 0.30 哪个大？", options: ["0.3", "0.30", "一样大"], answerIndex: 2, visualNote: "小数点后补零动画", difficulty: 3),
        QuizQuestion(id: "g4v2u4-q3", unitID: "g4v2u4", stem: "小数点向右移动一位，这个数会？", options: ["扩大 10 倍", "缩小 10 倍", "不变"], answerIndex: 0, visualNote: "小数点滑动 + 数值变化", difficulty: 3),
        QuizQuestion(id: "g4v2u5-q1", unitID: "g4v2u5", stem: "三角形内角和是多少度？", options: ["90 度", "180 度", "360 度"], answerIndex: 1, visualNote: "三个角拼成一条直线", difficulty: 3),
        QuizQuestion(id: "g4v2u5-q2", unitID: "g4v2u5", stem: "三根小棒长 3、4、8 厘米，能围成三角形吗？", options: ["能", "不能", "不一定"], answerIndex: 1, visualNote: "拼搭时最长边翘起", difficulty: 3),
        QuizQuestion(id: "g4v2u5-q3", unitID: "g4v2u5", stem: "三角形有几条高？", options: ["1 条", "3 条", "2 条"], answerIndex: 1, visualNote: "三个顶点分别画高", difficulty: 3),
        QuizQuestion(id: "g4v2u6-q1", unitID: "g4v2u6", stem: "5.6 - 2.8 = ？", options: ["2.8", "3.8", "2.2"], answerIndex: 0, visualNote: "竖式小数点对齐", difficulty: 3),
        QuizQuestion(id: "g4v2u6-q2", unitID: "g4v2u6", stem: "0.7 + 0.5 = ？", options: ["1.2", "0.12", "12"], answerIndex: 0, visualNote: "钱币：7 角 + 5 角", difficulty: 3),
        QuizQuestion(id: "g4v2u6-q3", unitID: "g4v2u6", stem: "小数加减法列竖式时要对齐什么？", options: ["小数点", "末位", "首位"], answerIndex: 0, visualNote: "错位演示 vs 正确对齐", difficulty: 3),
        QuizQuestion(id: "g4v2u7-q1", unitID: "g4v2u7", stem: "轴对称图形沿对称轴对折，两边会？", options: ["完全重合", "不一样", "变大"], answerIndex: 0, visualNote: "对折动画", difficulty: 2),
        QuizQuestion(id: "g4v2u7-q2", unitID: "g4v2u7", stem: "平移后图形的形状和大小？", options: ["不变", "变大", "变小"], answerIndex: 0, visualNote: "平移前后叠影对比", difficulty: 2),
        QuizQuestion(id: "g4v2u7-q3", unitID: "g4v2u7", stem: "正方形有几条对称轴？", options: ["2 条", "4 条", "1 条"], answerIndex: 1, visualNote: "四条折痕逐条高亮", difficulty: 2),
        QuizQuestion(id: "g4v2u8-q1", unitID: "g4v2u8", stem: "4 人分别得 3、5、7、9 颗星，平均每人几颗？", options: ["5 颗", "6 颗", "7 颗"], answerIndex: 1, visualNote: "移多补少动画", difficulty: 3),
        QuizQuestion(id: "g4v2u8-q2", unitID: "g4v2u8", stem: "平均数能反映一组数据的什么？", options: ["整体水平", "最大数", "最小数"], answerIndex: 0, visualNote: "平均数与极端值对比", difficulty: 3),
        QuizQuestion(id: "g4v2u8-q3", unitID: "g4v2u8", stem: "复式条形统计图能同时显示两组数据吗？", options: ["能", "不能", "只能显示一组"], answerIndex: 0, visualNote: "双色柱条并列", difficulty: 3),
        QuizQuestion(id: "g4v2u9-q1", unitID: "g4v2u9", stem: "搭配午餐时主要考虑什么？", options: ["营养均衡", "只看好吃", "只看便宜"], answerIndex: 0, visualNote: "配餐营养/成本双约束", difficulty: 3),
        QuizQuestion(id: "g4v2u9-q2", unitID: "g4v2u9", stem: "预算 10 元，A 餐 8 元、B 餐 12 元，能选哪个？", options: ["A 餐", "B 餐", "都能选"], answerIndex: 0, visualNote: "预算条对比", difficulty: 3),
        QuizQuestion(id: "g4v2u9-q3", unitID: "g4v2u9", stem: "食物热量常用的单位是？", options: ["千卡", "米", "克"], answerIndex: 0, visualNote: "食物热量表", difficulty: 3),
        QuizQuestion(id: "g4v2u10-q1", unitID: "g4v2u10", stem: "鸡兔共 10 只、脚共 28 只，兔有几只？", options: ["4 只", "5 只", "6 只"], answerIndex: 0, visualNote: "假设法：先全当鸡再补脚", difficulty: 4),
        QuizQuestion(id: "g4v2u10-q2", unitID: "g4v2u10", stem: "鸡兔共 8 只、脚共 22 只，鸡有几只？", options: ["5 只", "3 只", "4 只"], answerIndex: 0, visualNote: "假设法分步演示", difficulty: 4),
        QuizQuestion(id: "g4v2u10-q3", unitID: "g4v2u10", stem: "解决鸡兔同笼常用的方法是什么？", options: ["假设法", "画图法", "没法计算"], answerIndex: 0, visualNote: "解题步骤流程卡", difficulty: 4),
        QuizQuestion(id: "g5v1u1-q1", unitID: "g5v1u1", stem: "0.8 × 1.5 = ？", options: ["1.2", "0.12", "12"], answerIndex: 0, visualNote: "面积模型：8×15 小格再定小数点", difficulty: 3),
        QuizQuestion(id: "g5v1u1-q2", unitID: "g5v1u1", stem: "2.5 × 4 = ？", options: ["10", "1", "100"], answerIndex: 0, visualNote: "竖式计算 + 小数点定位", difficulty: 3),
        QuizQuestion(id: "g5v1u1-q3", unitID: "g5v1u1", stem: "两个因数一共有几位小数，积就有几位小数，这句话对吗？", options: ["对", "错", "不一定"], answerIndex: 0, visualNote: "小数位数计数演示", difficulty: 3),
        QuizQuestion(id: "g5v1u2-q1", unitID: "g5v1u2", stem: "数对 (3,4) 表示第几列第几行？", options: ["第 3 列第 4 行", "第 4 列第 3 行", "第 3 行第 4 列"], answerIndex: 0, visualNote: "网格定位点亮格子", difficulty: 2),
        QuizQuestion(id: "g5v1u2-q2", unitID: "g5v1u2", stem: "第 5 列第 2 行用数对怎么表示？", options: ["(5,2)", "(2,5)", "(5,5)"], answerIndex: 0, visualNote: "网格点选", difficulty: 2),
        QuizQuestion(id: "g5v1u2-q3", unitID: "g5v1u2", stem: "数对 (6,1) 和 (1,6) 表示的位置？", options: ["不同位置", "同一个位置", "相邻位置"], answerIndex: 0, visualNote: "两个格子同时点亮", difficulty: 2),
        QuizQuestion(id: "g5v1u3-q1", unitID: "g5v1u3", stem: "7.2 ÷ 0.9 = ？", options: ["8", "0.8", "80"], answerIndex: 0, visualNote: "小数点搬家动画", difficulty: 4),
        QuizQuestion(id: "g5v1u3-q2", unitID: "g5v1u3", stem: "1 ÷ 3 的商是？", options: ["0.333…（循环小数）", "0.3", "3"], answerIndex: 0, visualNote: "竖式除法循环标记", difficulty: 4),
        QuizQuestion(id: "g5v1u3-q3", unitID: "g5v1u3", stem: "除数是小数时，第一步要把它变成？", options: ["整数", "分数", "0"], answerIndex: 0, visualNote: "小数点同时移动演示", difficulty: 4),
        QuizQuestion(id: "g5v1u4-q1", unitID: "g5v1u4", stem: "袋里 5 个红球、1 个白球，摸到哪种的可能性大？", options: ["红球", "白球", "一样大"], answerIndex: 0, visualNote: "抽球模拟统计比例", difficulty: 2),
        QuizQuestion(id: "g5v1u4-q2", unitID: "g5v1u4", stem: "掷一枚硬币，正面朝上的可能性是？", options: ["1/2", "1/3", "1"], answerIndex: 0, visualNote: "抛币 100 次统计", difficulty: 2),
        QuizQuestion(id: "g5v1u4-q3", unitID: "g5v1u4", stem: "一定会发生的事件，可能性是？", options: ["1", "0", "1/2"], answerIndex: 0, visualNote: "必然事件/不可能事件对照", difficulty: 2),
        QuizQuestion(id: "g5v1u5-q1", unitID: "g5v1u5", stem: "3x + 5 = 20，x 等于几？", options: ["5", "15", "3"], answerIndex: 0, visualNote: "天平两边同时减 5 再除以 3", difficulty: 5),
        QuizQuestion(id: "g5v1u5-q2", unitID: "g5v1u5", stem: "x - 4 = 9，x 等于几？", options: ["13", "5", "36"], answerIndex: 0, visualNote: "天平两边同时加 4", difficulty: 5),
        QuizQuestion(id: "g5v1u5-q3", unitID: "g5v1u5", stem: "a × 3 用字母表示可以写成？", options: ["3a", "a3", "aaa"], answerIndex: 0, visualNote: "乘号省略规则演示", difficulty: 5),
        QuizQuestion(id: "g5v1u6-q1", unitID: "g5v1u6", stem: "底 6 米、高 4 米的三角形，面积是多少？", options: ["24 平方米", "12 平方米", "10 平方米"], answerIndex: 1, visualNote: "两个三角形拼成平行四边形", difficulty: 4),
        QuizQuestion(id: "g5v1u6-q2", unitID: "g5v1u6", stem: "平行四边形的面积等于什么？", options: ["底 × 高", "底 + 高", "底 × 高 ÷ 2"], answerIndex: 0, visualNote: "割补成长方形演示", difficulty: 4),
        QuizQuestion(id: "g5v1u6-q3", unitID: "g5v1u6", stem: "上底 3、下底 5、高 4 的梯形，面积是多少？", options: ["16", "32", "20"], answerIndex: 0, visualNote: "两个梯形拼成平行四边形", difficulty: 4),
        QuizQuestion(id: "g5v1u7-q1", unitID: "g5v1u7", stem: "20 米的路，每 5 米种一棵，两端都种，共几棵？", options: ["4 棵", "5 棵", "6 棵"], answerIndex: 1, visualNote: "树苗沿路排列，两端都种", difficulty: 4),
        QuizQuestion(id: "g5v1u7-q2", unitID: "g5v1u7", stem: "20 米的路，每 5 米一棵，两端都不种，共几棵？", options: ["3 棵", "4 棵", "5 棵"], answerIndex: 0, visualNote: "切换端点是否种", difficulty: 4),
        QuizQuestion(id: "g5v1u7-q3", unitID: "g5v1u7", stem: "20 米的路，每 5 米一棵，只种一端，共几棵？", options: ["4 棵", "5 棵", "6 棵"], answerIndex: 0, visualNote: "端点开关演示", difficulty: 4),
        QuizQuestion(id: "g5v1u8-q1", unitID: "g5v1u8", stem: "两枚骰子点数和，出现最多的是几？", options: ["7", "2", "12"], answerIndex: 0, visualNote: "掷 200 次柱状分布", difficulty: 3),
        QuizQuestion(id: "g5v1u8-q2", unitID: "g5v1u8", stem: "掷一枚骰子，点数大于 4 的情况有几种？", options: ["2 种", "4 种", "6 种"], answerIndex: 0, visualNote: "骰子面高亮 5、6", difficulty: 3),
        QuizQuestion(id: "g5v1u8-q3", unitID: "g5v1u8", stem: "判断游戏是否公平，要看双方获胜的？", options: ["可能性是否相等", "谁先玩", "谁力气大"], answerIndex: 0, visualNote: "公平性判断流程", difficulty: 3),
        QuizQuestion(id: "g5v2u1-q1", unitID: "g5v2u1", stem: "从正面看是 3 个正方形横排，至少要用几个小正方体？", options: ["1 个", "3 个", "6 个"], answerIndex: 1, visualNote: "3D 搭建 + 视图校验", difficulty: 2),
        QuizQuestion(id: "g5v2u1-q2", unitID: "g5v2u1", stem: "观察物体通常看哪三个方向？", options: ["正面、上面、侧面", "只有正面", "正面和背面"], answerIndex: 0, visualNote: "三视图同步旋转", difficulty: 2),
        QuizQuestion(id: "g5v2u1-q3", unitID: "g5v2u1", stem: "同一组小正方体，从上面和正面看到的一定相同吗？", options: ["不一定相同", "一定相同", "一定不同"], answerIndex: 0, visualNote: "多角度切换对比", difficulty: 2),
        QuizQuestion(id: "g5v2u2-q1", unitID: "g5v2u2", stem: "12 的因数有几个？", options: ["4 个", "6 个", "3 个"], answerIndex: 1, visualNote: "因数树逐支展开", difficulty: 3),
        QuizQuestion(id: "g5v2u2-q2", unitID: "g5v2u2", stem: "下面哪个数是质数？", options: ["9", "11", "15"], answerIndex: 1, visualNote: "因数个数筛选", difficulty: 3),
        QuizQuestion(id: "g5v2u2-q3", unitID: "g5v2u2", stem: "12 和 18 的最大公因数是？", options: ["6", "3", "36"], answerIndex: 0, visualNote: "因数重合部分高亮", difficulty: 3),
        QuizQuestion(id: "g5v2u3-q1", unitID: "g5v2u3", stem: "长 5、宽 4、高 3 的长方体，体积是多少？", options: ["60", "12", "47"], answerIndex: 0, visualNote: "3D 堆小方块填满", difficulty: 4),
        QuizQuestion(id: "g5v2u3-q2", unitID: "g5v2u3", stem: "棱长 3 的正方体，表面积是多少？", options: ["27", "54", "9"], answerIndex: 1, visualNote: "六个面展开计数", difficulty: 4),
        QuizQuestion(id: "g5v2u3-q3", unitID: "g5v2u3", stem: "1 立方分米等于几立方厘米？", options: ["100", "1000", "10"], answerIndex: 1, visualNote: "体积单位阶梯", difficulty: 4),
        QuizQuestion(id: "g5v2u4-q1", unitID: "g5v2u4", stem: "棱长 3 的正方体表面涂色，三面涂色的小方块有几个？", options: ["8 个", "6 个", "12 个"], answerIndex: 0, visualNote: "八个顶角高亮", difficulty: 4),
        QuizQuestion(id: "g5v2u4-q2", unitID: "g5v2u4", stem: "棱长 3 的正方体涂色，一面涂色的小方块有几个？", options: ["6 个", "12 个", "1 个"], answerIndex: 0, visualNote: "六个面中心高亮", difficulty: 4),
        QuizQuestion(id: "g5v2u4-q3", unitID: "g5v2u4", stem: "棱长 3 的正方体涂色，没有涂色的有几个？", options: ["1 个", "0 个", "8 个"], answerIndex: 0, visualNote: "中心隐藏块高亮", difficulty: 4),
        QuizQuestion(id: "g5v2u5-q1", unitID: "g5v2u5", stem: "12/18 约分后是多少？", options: ["2/3", "6/9", "3/4"], answerIndex: 0, visualNote: "分子分母同除动画", difficulty: 4),
        QuizQuestion(id: "g5v2u5-q2", unitID: "g5v2u5", stem: "3/4 化成小数是多少？", options: ["0.75", "0.34", "1.33"], answerIndex: 0, visualNote: "3÷4 竖式", difficulty: 4),
        QuizQuestion(id: "g5v2u5-q3", unitID: "g5v2u5", stem: "1/2 和 2/4 哪个大？", options: ["1/2", "2/4", "一样大"], answerIndex: 2, visualNote: "分数条完全重合", difficulty: 4),
        QuizQuestion(id: "g5v2u6-q1", unitID: "g5v2u6", stem: "旋转要说清楚中心、方向和什么？", options: ["角度", "颜色", "大小"], answerIndex: 0, visualNote: "旋转三要素卡", difficulty: 3),
        QuizQuestion(id: "g5v2u6-q2", unitID: "g5v2u6", stem: "绕点 O 顺时针旋转 90 度后，图形的位置？", options: ["改变了", "没改变", "变大了"], answerIndex: 0, visualNote: "旋转动画叠影", difficulty: 3),
        QuizQuestion(id: "g5v2u6-q3", unitID: "g5v2u6", stem: "旋转后图形的形状和大小？", options: ["不变", "变大", "变小"], answerIndex: 0, visualNote: "旋转前后重合对比", difficulty: 3),
        QuizQuestion(id: "g5v2u7-q1", unitID: "g5v2u7", stem: "1/2 + 1/3 = ？", options: ["5/6", "2/5", "1/6"], answerIndex: 0, visualNote: "先化成相同的分母再拼接", difficulty: 4),
        QuizQuestion(id: "g5v2u7-q2", unitID: "g5v2u7", stem: "5/6 - 1/3 = ？", options: ["1/2", "1/3", "4/3"], answerIndex: 0, visualNote: "通分后相减", difficulty: 4),
        QuizQuestion(id: "g5v2u7-q3", unitID: "g5v2u7", stem: "异分母分数相加要先做什么？", options: ["通分", "分子相加", "约分"], answerIndex: 0, visualNote: "分数相加前的准备步骤高亮", difficulty: 4),
        QuizQuestion(id: "g5v2u8-q1", unitID: "g5v2u8", stem: "通知 15 人，每人接到通知后再通知别人，最少几轮通知完？", options: ["3 轮", "4 轮", "15 轮"], answerIndex: 1, visualNote: "每轮人数翻倍扩散动画", difficulty: 4),
        QuizQuestion(id: "g5v2u8-q2", unitID: "g5v2u8", stem: "第 1 轮通知 1 人，第 2 轮最多再通知几人？", options: ["2 人", "3 人", "4 人"], answerIndex: 0, visualNote: "人数翻倍表", difficulty: 4),
        QuizQuestion(id: "g5v2u8-q3", unitID: "g5v2u8", stem: "每分钟人数翻倍，3 分钟后最多通知几人？", options: ["8 人", "6 人", "3 人"], answerIndex: 0, visualNote: "人数一轮比一轮多的动画", difficulty: 4),
        QuizQuestion(id: "g5v2u9-q1", unitID: "g5v2u9", stem: "折线统计图最适合看什么？", options: ["数量变化趋势", "各部分占比", "精确数量"], answerIndex: 0, visualNote: "折线描点动画", difficulty: 2),
        QuizQuestion(id: "g5v2u9-q2", unitID: "g5v2u9", stem: "复式折线图可以同时比较两组数据的变化吗？", options: ["可以", "不可以", "只能看一组"], answerIndex: 0, visualNote: "双折线并列", difficulty: 2),
        QuizQuestion(id: "g5v2u9-q3", unitID: "g5v2u9", stem: "折线上升说明数据在？", options: ["增加", "减少", "不变"], answerIndex: 0, visualNote: "折线段高亮", difficulty: 2),
        QuizQuestion(id: "g5v2u10-q1", unitID: "g5v2u10", stem: "9 个零件有 1 个轻一些，用天平最少称几次？", options: ["2 次", "3 次", "4 次"], answerIndex: 0, visualNote: "3-3-3 分组称量", difficulty: 4),
        QuizQuestion(id: "g5v2u10-q2", unitID: "g5v2u10", stem: "8 个零件中找 1 个次品，最少称几次？", options: ["2 次", "3 次", "4 次"], answerIndex: 1, visualNote: "2-2-2-2 分组称量", difficulty: 4),
        QuizQuestion(id: "g5v2u10-q3", unitID: "g5v2u10", stem: "把物品分成 3 组称，比分 2 组通常？", options: ["更快", "更慢", "一样"], answerIndex: 0, visualNote: "两种策略步数对比", difficulty: 4),
        QuizQuestion(id: "g6v1u1-q1", unitID: "g6v1u1", stem: "3/4 × 2/5 = ？", options: ["3/10", "3/9", "5/9"], answerIndex: 0, visualNote: "矩形面积模型：横竖切分重叠区", difficulty: 4),
        QuizQuestion(id: "g6v1u1-q2", unitID: "g6v1u1", stem: "2/3 × 6 = ？", options: ["4", "2", "9"], answerIndex: 0, visualNote: "6 个物体取其中 2/3", difficulty: 4),
        QuizQuestion(id: "g6v1u1-q3", unitID: "g6v1u1", stem: "分数乘法中，能约分的应该？", options: ["先约分再乘", "最后约分", "不约分"], answerIndex: 0, visualNote: "约分前后计算量对比", difficulty: 4),
        QuizQuestion(id: "g6v1u2-q1", unitID: "g6v1u2", stem: "北偏东 30 度，是从北往东转多少度？", options: ["30 度", "60 度", "90 度"], answerIndex: 0, visualNote: "罗盘指针转动", difficulty: 3),
        QuizQuestion(id: "g6v1u2-q2", unitID: "g6v1u2", stem: "确定一个位置需要方向和什么？", options: ["距离", "颜色", "时间"], answerIndex: 0, visualNote: "用方向和另一个条件标出位置", difficulty: 3),
        QuizQuestion(id: "g6v1u2-q3", unitID: "g6v1u2", stem: "A 在 B 的南偏西 40 度，那么 B 在 A 的？", options: ["北偏东 40 度", "南偏西 40 度", "正北"], answerIndex: 0, visualNote: "反向观测演示", difficulty: 3),
        QuizQuestion(id: "g6v1u3-q1", unitID: "g6v1u3", stem: "3/4 ÷ 2/5 = ？", options: ["15/8", "6/9", "1/2"], answerIndex: 0, visualNote: "除以分数等于乘倒数", difficulty: 4),
        QuizQuestion(id: "g6v1u3-q2", unitID: "g6v1u3", stem: "5/8 的倒数是？", options: ["8/5", "5/8", "1"], answerIndex: 0, visualNote: "分子分母互换动画", difficulty: 4),
        QuizQuestion(id: "g6v1u3-q3", unitID: "g6v1u3", stem: "除以一个分数，等于乘以它的？", options: ["倒数", "本身", "平方"], answerIndex: 0, visualNote: "分数除法的转换规则卡", difficulty: 4),
        QuizQuestion(id: "g6v1u4-q1", unitID: "g6v1u4", stem: "化简 12:18 = ？", options: ["2:3", "3:2", "6:9"], answerIndex: 0, visualNote: "前后项同除 6", difficulty: 4),
        QuizQuestion(id: "g6v1u4-q2", unitID: "g6v1u4", stem: "按 2:3 分 50 元，多的一份是多少元？", options: ["20 元", "30 元", "25 元"], answerIndex: 1, visualNote: "比例条分 5 份", difficulty: 4),
        QuizQuestion(id: "g6v1u4-q3", unitID: "g6v1u4", stem: "比的前项相当于除法里的？", options: ["被除数", "除数", "商"], answerIndex: 0, visualNote: "比与除法对照表", difficulty: 4),
        QuizQuestion(id: "g6v1u5-q1", unitID: "g6v1u5", stem: "半径 3 厘米的圆，周长约是多少？", options: ["18.84 厘米", "9.42 厘米", "28.26 厘米"], answerIndex: 0, visualNote: "圆滚动一周量长度", difficulty: 4),
        QuizQuestion(id: "g6v1u5-q2", unitID: "g6v1u5", stem: "半径 3 厘米的圆，面积约是多少？", options: ["28.26 平方厘米", "18.84 平方厘米", "9.42 平方厘米"], answerIndex: 0, visualNote: "扇形拼接近似长方形", difficulty: 4),
        QuizQuestion(id: "g6v1u5-q3", unitID: "g6v1u5", stem: "圆的周长大约是直径的多少倍？", options: ["3.14 倍", "2 倍", "6.28 倍"], answerIndex: 0, visualNote: "直径与周长对比", difficulty: 4),
        QuizQuestion(id: "g6v1u6-q1", unitID: "g6v1u6", stem: "0.75 化成百分数是？", options: ["75%", "7.5%", "0.75%"], answerIndex: 0, visualNote: "百格图按小数涂出对应的格子", difficulty: 3),
        QuizQuestion(id: "g6v1u6-q2", unitID: "g6v1u6", stem: "20 是 50 的百分之几？", options: ["40%", "20%", "50%"], answerIndex: 0, visualNote: "20÷50 计算演示", difficulty: 3),
        QuizQuestion(id: "g6v1u6-q3", unitID: "g6v1u6", stem: "百分数表示的是两个数的什么关系？", options: ["倍比关系", "和", "差"], answerIndex: 0, visualNote: "百分数与分数对照", difficulty: 3),
        QuizQuestion(id: "g6v1u7-q1", unitID: "g6v1u7", stem: "扇形统计图能看出各部分占整体的？", options: ["百分比", "具体数量变化", "总数"], answerIndex: 0, visualNote: "饼图扇区拖拽", difficulty: 2),
        QuizQuestion(id: "g6v1u7-q2", unitID: "g6v1u7", stem: "占 25% 的扇形，圆心角是多少度？", options: ["90 度", "25 度", "45 度"], answerIndex: 0, visualNote: "360×25% 演示", difficulty: 2),
        QuizQuestion(id: "g6v1u7-q3", unitID: "g6v1u7", stem: "扇形统计图中各部分百分比加起来是？", options: ["100%", "50%", "200%"], answerIndex: 0, visualNote: "扇区累加动画", difficulty: 2),
        QuizQuestion(id: "g6v1u8-q1", unitID: "g6v1u8", stem: "两条跑道半径相差 1.2 米，跑一圈相差约多少米？", options: ["7.54 米", "3.77 米", "1.2 米"], answerIndex: 0, visualNote: "2π×1.2 计算演示", difficulty: 4),
        QuizQuestion(id: "g6v1u8-q2", unitID: "g6v1u8", stem: "外圈比内圈一圈长多少，取决于什么？", options: ["半径差", "跑道颜色", "跑道长度"], answerIndex: 0, visualNote: "跑道参数调整", difficulty: 4),
        QuizQuestion(id: "g6v1u8-q3", unitID: "g6v1u8", stem: "起跑线前移是为了让每条跑道的？", options: ["路程相同", "宽度相同", "颜色相同"], answerIndex: 0, visualNote: "跑道示意图", difficulty: 4),
        QuizQuestion(id: "g6v1u9-q1", unitID: "g6v1u9", stem: "1 + 3 + 5 + 7 = ？", options: ["16", "15", "25"], answerIndex: 0, visualNote: "方块堆成 4×4 正方形", difficulty: 5),
        QuizQuestion(id: "g6v1u9-q2", unitID: "g6v1u9", stem: "1 + 3 + 5 + … + 9 的和是？", options: ["25", "20", "16"], answerIndex: 0, visualNote: "5×5 方块阵列", difficulty: 5),
        QuizQuestion(id: "g6v1u9-q3", unitID: "g6v1u9", stem: "连续奇数相加，和等于？", options: ["个数 × 个数", "末项 × 2", "无法计算"], answerIndex: 0, visualNote: "平方数规律演示", difficulty: 5),
        QuizQuestion(id: "g6v2u1-q1", unitID: "g6v2u1", stem: "比 0 小的数叫什么数？", options: ["负数", "正数", "零"], answerIndex: 0, visualNote: "温度计 0 刻度以下", difficulty: 3),
        QuizQuestion(id: "g6v2u1-q2", unitID: "g6v2u1", stem: "在数轴上，-3 和 -5 哪个更靠右？", options: ["-3", "-5", "一样"], answerIndex: 0, visualNote: "数轴左右定位", difficulty: 3),
        QuizQuestion(id: "g6v2u1-q3", unitID: "g6v2u1", stem: "零下 5 摄氏度记作？", options: ["-5℃", "5℃", "0℃"], answerIndex: 0, visualNote: "温度计与海拔场景", difficulty: 3),
        QuizQuestion(id: "g6v2u2-q1", unitID: "g6v2u2", stem: "原价 100 元的商品打八折，现价是多少？", options: ["80 元", "20 元", "92 元"], answerIndex: 0, visualNote: "购物结算分步演示", difficulty: 4),
        QuizQuestion(id: "g6v2u2-q2", unitID: "g6v2u2", stem: "三成是百分之几？", options: ["30%", "3%", "13%"], answerIndex: 0, visualNote: "成数与百分数对照", difficulty: 4),
        QuizQuestion(id: "g6v2u2-q3", unitID: "g6v2u2", stem: "税率是应纳税额与什么之比？", options: ["收入（营业额）", "商品重量", "利润"], answerIndex: 0, visualNote: "发票税率示例", difficulty: 4),
        QuizQuestion(id: "g6v2u3-q1", unitID: "g6v2u3", stem: "A 店满 100 减 20，B 店打八折，买 100 元商品哪家便宜？", options: ["一样便宜", "A 店", "B 店"], answerIndex: 0, visualNote: "两种优惠对比表", difficulty: 4),
        QuizQuestion(id: "g6v2u3-q2", unitID: "g6v2u3", stem: "存 1000 元，年利率 2%，存 2 年利息共多少？", options: ["40 元", "20 元", "1020 元"], answerIndex: 0, visualNote: "利息计算分步", difficulty: 4),
        QuizQuestion(id: "g6v2u3-q3", unitID: "g6v2u3", stem: "打折力度越大，价格会？", options: ["越低", "越高", "不变"], answerIndex: 0, visualNote: "折扣滑块看价格变化", difficulty: 4),
        QuizQuestion(id: "g6v2u4-q1", unitID: "g6v2u4", stem: "底面积 10、高 6 的圆柱，体积是多少？", options: ["60", "30", "20"], answerIndex: 0, visualNote: "3D 圆柱堆叠层计数", difficulty: 5),
        QuizQuestion(id: "g6v2u4-q2", unitID: "g6v2u4", stem: "等底等高的圆锥体积是圆柱的多少？", options: ["1/3", "1/2", "3 倍"], answerIndex: 0, visualNote: "倒水三次装满圆柱", difficulty: 5),
        QuizQuestion(id: "g6v2u4-q3", unitID: "g6v2u4", stem: "长方形绕一条边旋转一周会形成什么？", options: ["圆柱", "圆锥", "球"], answerIndex: 0, visualNote: "3D 旋转生成动画", difficulty: 5),
        QuizQuestion(id: "g6v2u5-q1", unitID: "g6v2u5", stem: "解比例 3:4 = x:8，x 等于几？", options: ["6", "4", "8"], answerIndex: 0, visualNote: "交叉相乘演示", difficulty: 5),
        QuizQuestion(id: "g6v2u5-q2", unitID: "g6v2u5", stem: "图上距离 2 厘米、比例尺 1:100000，实际距离是多少？", options: ["2 千米", "200 米", "20 千米"], answerIndex: 0, visualNote: "地图缩放换算", difficulty: 5),
        QuizQuestion(id: "g6v2u5-q3", unitID: "g6v2u5", stem: "速度一定时，路程和时间成什么比例？", options: ["正比例", "反比例", "不成比例"], answerIndex: 0, visualNote: "路程-时间表与图像", difficulty: 5),
        QuizQuestion(id: "g6v2u6-q1", unitID: "g6v2u6", stem: "前齿轮 48 齿、后齿轮 16 齿，蹬一圈后轮转几圈？", options: ["3 圈", "2 圈", "4 圈"], answerIndex: 0, visualNote: "齿轮联动动画", difficulty: 5),
        QuizQuestion(id: "g6v2u6-q2", unitID: "g6v2u6", stem: "车轮半径 0.3 米，转一圈大约走多远？", options: ["1.884 米", "0.942 米", "3.768 米"], answerIndex: 0, visualNote: "车轮滚动周长演示", difficulty: 5),
        QuizQuestion(id: "g6v2u6-q3", unitID: "g6v2u6", stem: "齿轮比越大，蹬一圈车子走得？", options: ["越远", "越近", "不变"], answerIndex: 0, visualNote: "换齿数对比行驶距离", difficulty: 5),
        QuizQuestion(id: "g6v2u7-q1", unitID: "g6v2u7", stem: "4 支笔放进 3 个抽屉，至少有一个抽屉放几支？", options: ["2 支", "1 支", "4 支"], answerIndex: 0, visualNote: "自动分配后指出重复抽屉", difficulty: 5),
        QuizQuestion(id: "g6v2u7-q2", unitID: "g6v2u7", stem: "13 个人中，至少有几人生日在同一个月？", options: ["2 人", "3 人", "1 人"], answerIndex: 0, visualNote: "12 个月份格分配演示", difficulty: 5),
        QuizQuestion(id: "g6v2u7-q3", unitID: "g6v2u7", stem: "鸽巢原理说的是：东西比抽屉多时，一定有一个抽屉放？", options: ["2 个及以上", "1 个", "0 个"], answerIndex: 0, visualNote: "抽屉原理示意动画", difficulty: 5),
    ]

    /// 1–3 岁数学启蒙 30 关（由 Tools/CurriculumData/early_levels.json 生成）。
    public static let earlyMathLevels: [LevelDefinition] = [
        LevelDefinition(
            id: 1,
            island: .shapeMagicCamp,
            guardian: .redFlame,
            template: .shapeMatch,
            itemKind: .gem,
            voicePrompt: "把圆圆的红宝石，轻轻放进圆形小框框里哦！",
            targetShapes: [.circle],
            distractorShapes: [],
            targetCount: 1
        ),
        LevelDefinition(
            id: 2,
            island: .shapeMagicCamp,
            guardian: .orangeMonkey,
            template: .shapeMatch,
            itemKind: .gem,
            voicePrompt: "找一找圆形和正方形，送它们回到魔法家园吧！",
            targetShapes: [.circle, .square],
            distractorShapes: [.heart],
            targetCount: 2
        ),
        LevelDefinition(
            id: 3,
            island: .shapeMagicCamp,
            guardian: .yellowChick,
            template: .shapeMatch,
            itemKind: .gem,
            voicePrompt: "尖尖的三角形在哪里呢？我们把三个形状都轻轻放好吧！",
            targetShapes: [.circle, .square, .triangle],
            distractorShapes: [.star],
            targetCount: 3
        ),
        LevelDefinition(
            id: 4,
            island: .shapeMagicCamp,
            guardian: .yellowChick,
            template: .tapCount,
            itemKind: .star,
            voicePrompt: SpokenPrompt.counting(item: .star),
            targetCount: 2,
            trayExtraKinds: [.gem],
            trayExtraCount: 2
        ),
        LevelDefinition(
            id: 5,
            island: .shapeMagicCamp,
            guardian: .pinkBunny,
            template: .shapeMatch,
            itemKind: .gem,
            voicePrompt: "认一认闪亮的星形和爱心，把它们放进魔法小框框吧！",
            targetShapes: [.star, .heart, .triangle],
            distractorShapes: [.circle, .diamond],
            targetCount: 3
        ),
        LevelDefinition(
            id: 6,
            island: .shapeMagicCamp,
            guardian: .greenLamb,
            template: .tapCount,
            itemKind: .apple,
            voicePrompt: SpokenPrompt.counting(item: .apple),
            targetCount: 3,
            trayExtraKinds: [.leaf],
            trayExtraCount: 2
        ),
        LevelDefinition(
            id: 7,
            island: .rainbowCountPark,
            guardian: .orangeMonkey,
            template: .tapCount,
            itemKind: .candy,
            voicePrompt: SpokenPrompt.counting(item: .candy),
            targetCount: 4,
            trayExtraKinds: [.gem, .star],
            trayExtraCount: 3
        ),
        LevelDefinition(
            id: 8,
            island: .rainbowCountPark,
            guardian: .cyanWolf,
            template: .tapCount,
            itemKind: .butterfly,
            voicePrompt: SpokenPrompt.counting(item: .butterfly),
            targetCount: 5,
            trayExtraKinds: [.leaf],
            trayExtraCount: 3
        ),
        LevelDefinition(
            id: 9,
            island: .rainbowCountPark,
            guardian: .bluePony,
            template: .shapeMatch,
            itemKind: .block,
            voicePrompt: "认识长方形和菱形啦！把四个魔法图形送回家吧！",
            targetShapes: [.rectangle, .diamond, .circle, .star],
            distractorShapes: [.square, .triangle],
            targetCount: 4
        ),
        LevelDefinition(
            id: 10,
            island: .rainbowCountPark,
            guardian: .redFlame,
            template: .tapCount,
            itemKind: .strawberry,
            voicePrompt: SpokenPrompt.counting(item: .strawberry),
            targetCount: 6,
            trayExtraKinds: [.apple],
            trayExtraCount: 3
        ),
        LevelDefinition(
            id: 11,
            island: .rainbowCountPark,
            guardian: .greenLamb,
            template: .tapCount,
            itemKind: .leaf,
            voicePrompt: SpokenPrompt.counting(item: .leaf),
            targetCount: 8,
            trayExtraKinds: [.butterfly],
            trayExtraCount: 4
        ),
        LevelDefinition(
            id: 12,
            island: .rainbowCountPark,
            guardian: .pinkBunny,
            template: .tapCount,
            itemKind: .gem,
            voicePrompt: SpokenPrompt.counting(item: .gem),
            targetCount: 10,
            trayExtraKinds: [.candy, .star],
            trayExtraCount: 4
        ),
        LevelDefinition(
            id: 13,
            island: .superAddStation,
            guardian: .redFlame,
            template: .visualAdd,
            itemKind: .apple,
            voicePrompt: SpokenPrompt.addition(item: .apple, left: 1, right: 1),
            leftOperand: 1,
            rightOperand: 1,
            answerOptions: [1, 2, 3],
            roundCount: 3,
            showsOptionNumberBadge: false
        ),
        LevelDefinition(
            id: 14,
            island: .superAddStation,
            guardian: .yellowChick,
            template: .visualAdd,
            itemKind: .star,
            voicePrompt: SpokenPrompt.addition(item: .star, left: 2, right: 1),
            leftOperand: 2,
            rightOperand: 1,
            answerOptions: [1, 3, 4],
            roundCount: 3,
            showsOptionNumberBadge: false
        ),
        LevelDefinition(
            id: 15,
            island: .superAddStation,
            guardian: .orangeMonkey,
            template: .visualAdd,
            itemKind: .block,
            voicePrompt: SpokenPrompt.addition(item: .block, left: 2, right: 2),
            leftOperand: 2,
            rightOperand: 2,
            answerOptions: [3, 4, 5],
            roundCount: 3,
            showsOptionNumberBadge: false
        ),
        LevelDefinition(
            id: 16,
            island: .superAddStation,
            guardian: .cyanWolf,
            template: .visualAdd,
            itemKind: .duck,
            voicePrompt: SpokenPrompt.addition(item: .duck, left: 3, right: 2),
            leftOperand: 3,
            rightOperand: 2,
            answerOptions: [4, 5, 7],
            roundCount: 3,
            showsOptionNumberBadge: false
        ),
        LevelDefinition(
            id: 17,
            island: .superAddStation,
            guardian: .greenLamb,
            template: .visualAdd,
            itemKind: .candy,
            voicePrompt: SpokenPrompt.addition(item: .candy, left: 4, right: 3),
            leftOperand: 4,
            rightOperand: 3,
            answerOptions: [5, 7, 8],
            roundCount: 3,
            showsOptionNumberBadge: false
        ),
        LevelDefinition(
            id: 18,
            island: .superAddStation,
            guardian: .bluePony,
            template: .visualAdd,
            itemKind: .gem,
            voicePrompt: SpokenPrompt.addition(item: .gem, left: 5, right: 4),
            leftOperand: 5,
            rightOperand: 4,
            answerOptions: [7, 9, 11],
            roundCount: 3,
            showsOptionNumberBadge: false
        ),
        LevelDefinition(
            id: 19,
            island: .monsterSubValley,
            guardian: .cyanWolf,
            template: .visualSubtract,
            itemKind: .balloon,
            voicePrompt: SpokenPrompt.subtraction(item: .balloon, left: 3, right: 1),
            leftOperand: 3,
            rightOperand: 1,
            answerOptions: [1, 2, 3],
            roundCount: 3,
            showsOptionNumberBadge: false
        ),
        LevelDefinition(
            id: 20,
            island: .monsterSubValley,
            guardian: .orangeMonkey,
            template: .visualSubtract,
            itemKind: .cookie,
            voicePrompt: SpokenPrompt.subtraction(item: .cookie, left: 5, right: 2),
            leftOperand: 5,
            rightOperand: 2,
            answerOptions: [2, 3, 5],
            roundCount: 3,
            showsOptionNumberBadge: false
        ),
        LevelDefinition(
            id: 21,
            island: .monsterSubValley,
            guardian: .yellowChick,
            template: .visualSubtract,
            itemKind: .butterfly,
            voicePrompt: SpokenPrompt.subtraction(item: .butterfly, left: 7, right: 3),
            leftOperand: 7,
            rightOperand: 3,
            answerOptions: [2, 4, 5],
            roundCount: 3,
            showsOptionNumberBadge: false
        ),
        LevelDefinition(
            id: 22,
            island: .monsterSubValley,
            guardian: .redFlame,
            template: .visualSubtract,
            itemKind: .strawberry,
            voicePrompt: SpokenPrompt.subtraction(item: .strawberry, left: 9, right: 4),
            leftOperand: 9,
            rightOperand: 4,
            answerOptions: [4, 5, 7],
            roundCount: 3,
            showsOptionNumberBadge: false
        ),
        LevelDefinition(
            id: 23,
            island: .monsterSubValley,
            guardian: .bluePony,
            template: .visualAdd,
            itemKind: .star,
            voicePrompt: SpokenPrompt.addition(item: .star, left: 10, right: 2),
            leftOperand: 10,
            rightOperand: 2,
            answerOptions: [10, 12, 14],
            roundCount: 3,
            showsOptionNumberBadge: false
        ),
        LevelDefinition(
            id: 24,
            island: .monsterSubValley,
            guardian: .greenLamb,
            template: .tapCount,
            itemKind: .apple,
            voicePrompt: SpokenPrompt.counting(item: .apple),
            targetCount: 15,
            trayExtraKinds: [.star, .gem],
            trayExtraCount: 5
        ),
        LevelDefinition(
            id: 25,
            island: .rainbowCastle20,
            guardian: .pinkBunny,
            template: .visualAdd,
            itemKind: .gem,
            voicePrompt: SpokenPrompt.addition(item: .gem, left: 10, right: 6),
            leftOperand: 10,
            rightOperand: 6,
            answerOptions: [14, 16, 18],
            roundCount: 3,
            showsOptionNumberBadge: false
        ),
        LevelDefinition(
            id: 26,
            island: .rainbowCastle20,
            guardian: .yellowChick,
            template: .patternBuild,
            itemKind: .gem,
            voicePrompt: "按规律补全彩虹桥，再把魔法光珠都点一点，数一数有几颗！",
            patternSequence: [.circle, .square, .circle, .square, .circle],
            missingPatternIndex: 4,
            targetCount: 17,
            trayExtraKinds: [.star],
            trayExtraCount: 3
        ),
        LevelDefinition(
            id: 27,
            island: .rainbowCastle20,
            guardian: .cyanWolf,
            template: .visualAdd,
            itemKind: .star,
            voicePrompt: SpokenPrompt.addition(item: .star, left: 9, right: 9),
            leftOperand: 9,
            rightOperand: 9,
            answerOptions: [16, 18, 20],
            roundCount: 3,
            showsOptionNumberBadge: false
        ),
        LevelDefinition(
            id: 28,
            island: .rainbowCastle20,
            guardian: .bluePony,
            template: .visualSubtract,
            itemKind: .bubble,
            voicePrompt: SpokenPrompt.subtraction(item: .bubble, left: 19, right: 4),
            leftOperand: 19,
            rightOperand: 4,
            answerOptions: [13, 15, 17],
            roundCount: 3,
            showsOptionNumberBadge: false
        ),
        LevelDefinition(
            id: 29,
            island: .rainbowCastle20,
            guardian: .greenLamb,
            template: .tapCount,
            itemKind: .gem,
            voicePrompt: SpokenPrompt.counting(item: .gem),
            targetCount: 20,
            trayExtraKinds: [.candy, .star],
            trayExtraCount: 4
        ),
        LevelDefinition(
            id: 30,
            island: .rainbowCastle20,
            guardian: .pinkBunny,
            template: .visualAdd,
            itemKind: .gem,
            voicePrompt: SpokenPrompt.addition(item: .gem, left: 10, right: 10),
            celebrationVoice: "哇！你通关了全部三十关，成为最闪亮的彩虹护卫队小英雄啦！",
            leftOperand: 10,
            rightOperand: 10,
            answerOptions: [18, 19, 20],
            roundCount: 3,
            showsOptionNumberBadge: false
        ),
    ]

    /// 4–6 岁（一年级上册）关卡配置（由 Tools/CurriculumData/toddler_specs.json 生成）。
    public struct ToddlerSpec: Sendable {
        public let unitID: String
        public let template: StageTemplate
        public let prompt: String
        public let itemKind: VisualItemKind
        public let targetCount: Int
        public let left: Int
        public let right: Int
        public let options: [Int]
        public let extras: Int
        public let relation: SpatialRelation?
        public let anchor: SpatialAnchor
        public let clockTime: ClockReading?
        public let clockChoices: [ClockReading]
        public let solidTarget: SolidShapeKind
        public let solidChoices: [SolidShapeKind]

        public init(
            unitID: String,
            template: StageTemplate,
            prompt: String,
            itemKind: VisualItemKind = .star,
            targetCount: Int = 1,
            left: Int = 0,
            right: Int = 0,
            options: [Int] = [],
            extras: Int = 0,
            relation: SpatialRelation? = nil,
            anchor: SpatialAnchor = .tree,
            clockTime: ClockReading? = nil,
            clockChoices: [ClockReading] = [],
            solidTarget: SolidShapeKind = .cube,
            solidChoices: [SolidShapeKind] = []
        ) {
            self.unitID = unitID
            self.template = template
            self.prompt = prompt
            self.itemKind = itemKind
            self.targetCount = targetCount
            self.left = left
            self.right = right
            self.options = options
            self.extras = extras
            self.relation = relation
            self.anchor = anchor
            self.clockTime = clockTime
            self.clockChoices = clockChoices
            self.solidTarget = solidTarget
            self.solidChoices = solidChoices
        }
    }

    /// 一年级上册 8 个单元 × 31 关。
    public static let toddlerSpecs: [ToddlerSpec] = [
        ToddlerSpec(unitID: "g1v1u1", template: .tapCount, prompt: "数一数，屏幕上有几颗星星？", itemKind: .star, targetCount: 3, extras: 1),
        ToddlerSpec(unitID: "g1v1u1", template: .tapCount, prompt: "数一数，一共有几个苹果？", itemKind: .apple, targetCount: 4, extras: 2),
        ToddlerSpec(unitID: "g1v1u1", template: .tapCount, prompt: "数一数，一共有几个气球？", itemKind: .balloon, targetCount: 5, extras: 2),
        ToddlerSpec(unitID: "g1v1u1", template: .tapCount, prompt: "数一数，一共有几块饼干？", itemKind: .cookie, targetCount: 6, extras: 3),
        ToddlerSpec(unitID: "g1v1u2", template: .spatialPlace, prompt: "把小超人放到大树的上面！", relation: .above, anchor: .tree),
        ToddlerSpec(unitID: "g1v1u2", template: .spatialPlace, prompt: "小超人想躲到小椅子的下面，帮帮他！", relation: .below, anchor: .table),
        ToddlerSpec(unitID: "g1v1u2", template: .spatialPlace, prompt: "把彩虹球放到收纳箱的左边！", relation: .left, anchor: .box),
        ToddlerSpec(unitID: "g1v1u2", template: .spatialPlace, prompt: "最后请把小超人放到书架的右边！", relation: .right, anchor: .shelf),
        ToddlerSpec(unitID: "g1v1u3", template: .visualAdd, prompt: "一颗宝石加一颗宝石，一共几颗？", itemKind: .gem, targetCount: 2, left: 1, right: 1, options: [2, 1, 3]),
        ToddlerSpec(unitID: "g1v1u3", template: .visualAdd, prompt: "两颗糖再加两颗，一共几颗？", itemKind: .candy, targetCount: 4, left: 2, right: 2, options: [4, 3, 5]),
        ToddlerSpec(unitID: "g1v1u3", template: .visualSubtract, prompt: "五个苹果吃掉两个，还剩几个？", itemKind: .apple, targetCount: 3, left: 5, right: 2, options: [3, 2, 4]),
        ToddlerSpec(unitID: "g1v1u3", template: .visualSubtract, prompt: "四颗草莓拿走一颗，还剩几颗？", itemKind: .strawberry, targetCount: 3, left: 4, right: 1, options: [3, 2, 5]),
        ToddlerSpec(unitID: "g1v1u4", template: .solidShape, prompt: "找一找，哪个和上面是同一种图形？", solidTarget: .cube, solidChoices: [.sphere, .cube, .cuboid]),
        ToddlerSpec(unitID: "g1v1u4", template: .solidShape, prompt: "哪个是长方体？", solidTarget: .cuboid, solidChoices: [.cuboid, .cylinder, .cube]),
        ToddlerSpec(unitID: "g1v1u4", template: .solidShape, prompt: "哪个是圆柱？它上下两个面一样大。", solidTarget: .cylinder, solidChoices: [.sphere, .cylinder, .cuboid]),
        ToddlerSpec(unitID: "g1v1u4", template: .solidShape, prompt: "哪个是球？它圆圆的，到处滚。", solidTarget: .sphere, solidChoices: [.cylinder, .sphere, .cube]),
        ToddlerSpec(unitID: "g1v1u5", template: .tapCount, prompt: "数一数，一共有几只蝴蝶？", itemKind: .butterfly, targetCount: 7, extras: 1),
        ToddlerSpec(unitID: "g1v1u5", template: .tapCount, prompt: "数一数，一共有几片小叶子？", itemKind: .leaf, targetCount: 8, extras: 1),
        ToddlerSpec(unitID: "g1v1u5", template: .tapCount, prompt: "数一数，一共有几个泡泡？", itemKind: .bubble, targetCount: 9, extras: 2),
        ToddlerSpec(unitID: "g1v1u5", template: .tapCount, prompt: "数一数，宝石一共有几颗？", itemKind: .gem, targetCount: 10, extras: 2),
        ToddlerSpec(unitID: "g1v1u6", template: .tapCount, prompt: "数一数，一共有几颗糖？", itemKind: .candy, targetCount: 11),
        ToddlerSpec(unitID: "g1v1u6", template: .tapCount, prompt: "数一数，一共有几块饼干？", itemKind: .cookie, targetCount: 13),
        ToddlerSpec(unitID: "g1v1u6", template: .tapCount, prompt: "数一数，一共有几个气球？", itemKind: .balloon, targetCount: 15),
        ToddlerSpec(unitID: "g1v1u6", template: .tapCount, prompt: "数一数，一共有几块积木？", itemKind: .block, targetCount: 16),
        ToddlerSpec(unitID: "g1v1u7", template: .clockRead, prompt: "看看钟表，现在是几点？", clockTime: ClockReading(hour: 3, minute: 0), clockChoices: [ClockReading(hour: 3, minute: 0), ClockReading(hour: 4, minute: 0), ClockReading(hour: 2, minute: 0)]),
        ToddlerSpec(unitID: "g1v1u7", template: .clockRead, prompt: "时针指到 6，分针指到 12，现在是几点？", clockTime: ClockReading(hour: 6, minute: 0), clockChoices: [ClockReading(hour: 6, minute: 0), ClockReading(hour: 7, minute: 0), ClockReading(hour: 5, minute: 0)]),
        ToddlerSpec(unitID: "g1v1u7", template: .clockRead, prompt: "看看钟表，现在是几点？", clockTime: ClockReading(hour: 9, minute: 0), clockChoices: [ClockReading(hour: 9, minute: 0), ClockReading(hour: 10, minute: 0), ClockReading(hour: 8, minute: 0)]),
        ToddlerSpec(unitID: "g1v1u7", template: .clockRead, prompt: "分针走到 6 啦，现在是几点半？", clockTime: ClockReading(hour: 3, minute: 30), clockChoices: [ClockReading(hour: 3, minute: 30), ClockReading(hour: 3, minute: 0), ClockReading(hour: 4, minute: 30)]),
        ToddlerSpec(unitID: "g1v1u8", template: .visualAdd, prompt: "九颗宝石加两颗，一共几颗？", itemKind: .gem, targetCount: 11, left: 9, right: 2, options: [11, 10, 12]),
        ToddlerSpec(unitID: "g1v1u8", template: .visualAdd, prompt: "八个苹果加五个，一共几个？", itemKind: .apple, targetCount: 13, left: 8, right: 5, options: [13, 12, 14]),
        ToddlerSpec(unitID: "g1v1u8", template: .visualAdd, prompt: "八块饼干加九块，一共几块？", itemKind: .cookie, targetCount: 17, left: 8, right: 9, options: [17, 16, 18]),
    ]

    /// 语文启蒙分学段课程数据（由 Tools/CurriculumData/chinese_lessons.json 生成）。
    public static let chineseLessons: [AgeGroup: [ChineseLesson]] = [
        .oneToThree: [
            ChineseLesson(kind: .pinyin, target: "a", spokenTarget: "啊", options: ["a", "o", "e"], answerIndex: 0, exampleWord: "阿姨", exampleEmoji: "👩"),
            ChineseLesson(kind: .pinyin, target: "o", spokenTarget: "喔", options: ["o", "a", "u"], answerIndex: 0, exampleWord: "公鸡", exampleEmoji: "🐓"),
            ChineseLesson(kind: .pinyin, target: "e", spokenTarget: "鹅", options: ["e", "i", "a"], answerIndex: 0, exampleWord: "白鹅", exampleEmoji: "🦢"),
            ChineseLesson(kind: .pinyin, target: "i", spokenTarget: "衣", options: ["i", "u", "e"], answerIndex: 0, exampleWord: "衣服", exampleEmoji: "👕"),
            ChineseLesson(kind: .pinyin, target: "u", spokenTarget: "乌", options: ["u", "ü", "o"], answerIndex: 0, exampleWord: "乌龟", exampleEmoji: "🐢"),
            ChineseLesson(kind: .pinyin, target: "ü", spokenTarget: "迂", options: ["ü", "u", "i"], answerIndex: 0, exampleWord: "小鱼", exampleEmoji: "🐟"),
            ChineseLesson(kind: .character, target: "日", options: ["日", "月", "口"], answerIndex: 0, exampleWord: "太阳", exampleEmoji: "☀️"),
            ChineseLesson(kind: .character, target: "月", options: ["月", "日", "目"], answerIndex: 0, exampleWord: "月亮", exampleEmoji: "🌙"),
            ChineseLesson(kind: .character, target: "山", options: ["山", "水", "火"], answerIndex: 0, exampleWord: "高山", exampleEmoji: "⛰️"),
            ChineseLesson(kind: .character, target: "水", options: ["水", "木", "小"], answerIndex: 0, exampleWord: "河水", exampleEmoji: "💧"),
            ChineseLesson(kind: .character, target: "火", options: ["火", "大", "人"], answerIndex: 0, exampleWord: "火苗", exampleEmoji: "🔥"),
            ChineseLesson(kind: .character, target: "木", options: ["木", "禾", "本"], answerIndex: 0, exampleWord: "树木", exampleEmoji: "🌳"),
            ChineseLesson(kind: .writing, target: "一", exampleWord: "一个", exampleEmoji: "1️⃣", writingTip: "从左向右，写一横。"),
            ChineseLesson(kind: .writing, target: "二", exampleWord: "两个", exampleEmoji: "2️⃣", writingTip: "先写上横，再写下横。"),
            ChineseLesson(kind: .writing, target: "三", exampleWord: "三个", exampleEmoji: "3️⃣", writingTip: "从上到下，写三横。"),
            ChineseLesson(kind: .writing, target: "人", exampleWord: "一个人", exampleEmoji: "🧍", writingTip: "先写撇，再写捺。"),
            ChineseLesson(kind: .writing, target: "口", exampleWord: "小口", exampleEmoji: "👄", writingTip: "先写竖，再写横折，最后封口。"),
            ChineseLesson(kind: .writing, target: "日", exampleWord: "日光", exampleEmoji: "☀️", writingTip: "先写外框，再写中间一横。"),
        ],
        .fourToSix: [
            ChineseLesson(kind: .pinyin, target: "b", spokenTarget: "播", options: ["b", "p", "m"], answerIndex: 0, exampleWord: "爸爸", exampleEmoji: "👨"),
            ChineseLesson(kind: .pinyin, target: "p", spokenTarget: "坡", options: ["p", "b", "t"], answerIndex: 0, exampleWord: "山坡", exampleEmoji: "⛰️"),
            ChineseLesson(kind: .pinyin, target: "m", spokenTarget: "摸", options: ["m", "f", "n"], answerIndex: 0, exampleWord: "妈妈", exampleEmoji: "👩"),
            ChineseLesson(kind: .pinyin, target: "f", spokenTarget: "佛", options: ["f", "p", "b"], answerIndex: 0, exampleWord: "风车", exampleEmoji: "🌬️"),
            ChineseLesson(kind: .pinyin, target: "d", spokenTarget: "得", options: ["d", "t", "b"], answerIndex: 0, exampleWord: "大象", exampleEmoji: "🐘"),
            ChineseLesson(kind: .pinyin, target: "t", spokenTarget: "特", options: ["t", "d", "p"], answerIndex: 0, exampleWord: "太阳", exampleEmoji: "☀️"),
            ChineseLesson(kind: .character, target: "天", options: ["天", "大", "夫"], answerIndex: 0, exampleWord: "天空", exampleEmoji: "🌤️"),
            ChineseLesson(kind: .character, target: "地", options: ["地", "他", "池"], answerIndex: 0, exampleWord: "大地", exampleEmoji: "🌍"),
            ChineseLesson(kind: .character, target: "云", options: ["云", "去", "会"], answerIndex: 0, exampleWord: "白云", exampleEmoji: "☁️"),
            ChineseLesson(kind: .character, target: "雨", options: ["雨", "雪", "雷"], answerIndex: 0, exampleWord: "下雨", exampleEmoji: "🌧️"),
            ChineseLesson(kind: .character, target: "田", options: ["田", "口", "日"], answerIndex: 0, exampleWord: "田地", exampleEmoji: "🌾"),
            ChineseLesson(kind: .character, target: "禾", options: ["禾", "木", "本"], answerIndex: 0, exampleWord: "禾苗", exampleEmoji: "🌱"),
            ChineseLesson(kind: .writing, target: "上", exampleWord: "向上", exampleEmoji: "⬆️", writingTip: "先写竖，再写短横，最后写长横。"),
            ChineseLesson(kind: .writing, target: "下", exampleWord: "向下", exampleEmoji: "⬇️", writingTip: "先写横，再写竖，最后写点。"),
            ChineseLesson(kind: .writing, target: "大", exampleWord: "大象", exampleEmoji: "🐘", writingTip: "先写横，再写撇和捺。"),
            ChineseLesson(kind: .writing, target: "小", exampleWord: "小鸟", exampleEmoji: "🐦", writingTip: "先写竖钩，再写左右两点。"),
            ChineseLesson(kind: .writing, target: "土", exampleWord: "土地", exampleEmoji: "🟫", writingTip: "先写短横，再写竖，最后写长横。"),
            ChineseLesson(kind: .writing, target: "王", exampleWord: "国王", exampleEmoji: "🤴", writingTip: "先写两横，再写竖，最后写长横。"),
        ],
        .sixToTwelve: [
            ChineseLesson(kind: .pinyin, target: "z", spokenTarget: "资", options: ["z", "zh", "c"], answerIndex: 0, exampleWord: "自己", exampleEmoji: "🧒"),
            ChineseLesson(kind: .pinyin, target: "c", spokenTarget: "雌", options: ["c", "ch", "s"], answerIndex: 0, exampleWord: "草地", exampleEmoji: "🌱"),
            ChineseLesson(kind: .pinyin, target: "s", spokenTarget: "思", options: ["s", "sh", "z"], answerIndex: 0, exampleWord: "思考", exampleEmoji: "💭"),
            ChineseLesson(kind: .pinyin, target: "zh", spokenTarget: "知", options: ["zh", "z", "ch"], answerIndex: 0, exampleWord: "知道", exampleEmoji: "💡"),
            ChineseLesson(kind: .pinyin, target: "ch", spokenTarget: "吃", options: ["ch", "c", "sh"], answerIndex: 0, exampleWord: "吃饭", exampleEmoji: "🍚"),
            ChineseLesson(kind: .pinyin, target: "sh", spokenTarget: "诗", options: ["sh", "s", "zh"], answerIndex: 0, exampleWord: "书本", exampleEmoji: "📚"),
            ChineseLesson(kind: .character, target: "休", options: ["休", "体", "林"], answerIndex: 0, exampleWord: "休息", exampleEmoji: "🛋️"),
            ChineseLesson(kind: .character, target: "明", options: ["明", "朋", "晴"], answerIndex: 0, exampleWord: "明亮", exampleEmoji: "✨"),
            ChineseLesson(kind: .character, target: "林", options: ["林", "森", "休"], answerIndex: 0, exampleWord: "树林", exampleEmoji: "🌲"),
            ChineseLesson(kind: .character, target: "森", options: ["森", "林", "众"], answerIndex: 0, exampleWord: "森林", exampleEmoji: "🌳"),
            ChineseLesson(kind: .character, target: "从", options: ["从", "众", "人"], answerIndex: 0, exampleWord: "跟从", exampleEmoji: "👣"),
            ChineseLesson(kind: .character, target: "众", options: ["众", "从", "合"], answerIndex: 0, exampleWord: "众人", exampleEmoji: "👨‍👩‍👧"),
            ChineseLesson(kind: .writing, target: "中", exampleWord: "中间", exampleEmoji: "🎯", writingTip: "先写口，再用一竖穿过中间。"),
            ChineseLesson(kind: .writing, target: "心", exampleWord: "开心", exampleEmoji: "❤️", writingTip: "注意卧钩和三个点的位置。"),
            ChineseLesson(kind: .writing, target: "云", exampleWord: "云朵", exampleEmoji: "☁️", writingTip: "先写两横，再写撇折和点。"),
            ChineseLesson(kind: .writing, target: "天", exampleWord: "天空", exampleEmoji: "🌤️", writingTip: "先写两横，再写撇和捺。"),
            ChineseLesson(kind: .writing, target: "木", exampleWord: "树木", exampleEmoji: "🌳", writingTip: "先写横和竖，再写撇和捺。"),
            ChineseLesson(kind: .writing, target: "禾", exampleWord: "禾苗", exampleEmoji: "🌾", writingTip: "先写撇，再按木字的笔顺书写。"),
        ],
        .twelvePlus: [],
    ]
}

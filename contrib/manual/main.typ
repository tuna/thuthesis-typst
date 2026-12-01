#import "/src/lib.typ" as tntt

#let (
  ..config,
  /// global utilities
  use-cjk-fonts,
  use-twoside,
  /// layouts
  meta,
  doc,
  front-matter,
  main-matter,
  back-matter,
  /// pages
  fonts-display,
  cover,
  cover-en,
  spine,
  committee,
  copyright,
  abstract,
  abstract-en,
  outline-wrapper,
  master-list,
  figure-table-list,
  figure-list,
  table-list,
  equation-list,
  notation,
  bilingual-bibliography,
  acknowledge,
  declaration,
  achievement,
  record-sheet,
  comments,
  resolution,
) = tntt.define-config(
  lang: "zh",
  // 学位层级，可选值: bachelor, master, doctor, postdoc
  // 模板内容会根据学位自动调整，对于不需要的内容会自动忽略
  degree: "master",
  degree-type: "academic",
  // 盲审模式，启用后会隐藏作者信息和部分页面
  anonymous: false,
  // 双面模式，会在部分页面后加入空白页，便于打印
  // 启用双面打印时，可选值: no-header, no-numbering, no-content, blank-only
  // - no-header: 不显示页眉
  // - no-numbering: 不显示页码
  // - no-content: 不显示页眉和页码（设置为 true 时默认为此）
  // - blank-only: 仅插入空白页，不更新页码计数器
  twoside: false,
  // 如下的信息会写入到 PDF 元数据中
  info: (
    title: ("清华大学学位论文 Typst 模板", "使用示例文档 v0.1.0"),
    // 等价于
    // title: "清华大学学位论文 Typst 模板\n使用示例文档 v0.1.0",
    author: "薛瑞尼",
    // 论文提交日期，封面仅显示年月，但具体日期会写入到 PDF 元数据中
    date: datetime(year: 2026, month: 8, day: 8),
    // 指定论文提交日期，可填写任意时间
    // date: datetime(year: 2026, month: 5, day: 30),
    // （并不建议）将日期具体到时分秒，需要自行换算到 UTC 时间
    // 如下设置日期为北京时间 2026 年 5 月 30 日 10:30 AM，对应 UTC 时间的 2:30 AM
    // date: datetime(year: 2026, month: 5, day: 30, hour: 2, minute: 30, second: 0),
  ),
  bibliography: read("main.bib"), // 参考文献源
  // 内置字体预设：windows、macos、fandol、ubuntu，也可以传入字体字典自行配置
  // 自定义字体字典时请勿修改其中定义的键值，除 Math 数学字体外，
  // 修改西文字体时请使用 `latin-in-cjk` 覆盖字体范围：
  // 对于 MacOS 用户，可以使用 `Songti SC`、`Heiti SC`、`Kaiti SC`、`Fangsong SC` 和 `Menlo` 作为替代；
  // 对于 Linux 用户，可以使用 `Source Han Serif`、`Source Han Sans`、`Source Han Mono` 或文泉驿字体等进行配置
  fonts: "windows", // 应用字体配置
)

// 设置 `use-latexref` 为 true 后可启用 LaTeX/i-figured 引用兼容模式（引用标签时可添加 `fig:` 等前缀）
// 默认设置 `<->` 标签为不编号的行间公式标签，设置 `unnumbered-label` 为 "" 或 none 以禁用此行为
#show: it => meta(it)
// 上面的写法等价于如下写法，但由于技术限制，该写法会导致 meta 的类型提示损坏，因而此处显式使用函数调用
// #show: meta

// 字体展示测试页，在配置好字体后请注释或删除此项
// #fonts-display()

// 中文封面页
#cover(
  // 用于中文封面的额外信息
  info: (
    //! 研究生/本科生封面信息 / Graduate and bachelor cover fields.
    department: "计算机科学与技术系",
    major: "计算机科学与技术",
    // 学位名称，可按学术类型或是工程类型编写，对本科生无效
    degree-name: "工学硕士",
    supervisor: ("郑纬民", "教授"),
    co-supervisor: ("陈文光", "教授"),
    // 多指导老师示例
    // supervisor: ("某某某", "教授", "某某", "副教授"),
    // 联合指导教师/副指导教师，通常本科生不填写
    // co-supervisor: ("某某某", "教授"),
    //! 博士后研究报告专用信息 / Postdoc report fields.
    clc: "分类号",
    udc: "UDC",
    id: "编号",
    secret: "",
    // 流动站（一级学科）与专业（二级学科）名称
    discipline-1: "计算机科学与技术",
    discipline-2: "系统结构",
    start-date: datetime(year: 2024, month: 7, day: 1),
    end-date: datetime(year: 2026, month: 6, day: 30),
    title-en: "Postdoctoral Research Report Title",
  ),
  // 将 co-supervisor 显示为副指导教师而非联合指导教师
  // department, major, author, supervisor 也可用类似方式调整
  // info-items: (co-supervisor: "副指导教师"),
)

// 英文封面页，仅适用于研究生及以上
#cover-en(
  // 用于英文封面的额外信息
  info: (
    title: "An Introduction to Typst Thesis Template of Tsinghua University",
    author: "Xue Ruini",
    major: "Computer Science and Technology",
    degree-name: "Master of Science",
    supervisor: ("Professor Zheng Weimin",),
    co-supervisor: ("Professor Chen Wenguang",),
  ),
)

// 书脊页，建议仅在打印时启用
#spine()

/// ----------- ///
/// Doc Layouts ///
/// ----------- ///
#show: it => doc(it)

// 强制让 × 使用中文字体显示，此处仅为让示例文档美观显示，可删除
#show "×": set text(font: use-cjk-fonts("SongTi"))

// 学位论文指导小组、公开评阅人和答辩委员会名单，仅适用于研究生及以上
// committee 的信息不会从 info 中继承，需要单独提供，如下内容仅供参考
// 定义的 supervisors, reviewers 和 defenders 键值名称请勿修改
// 请确保每个成员的信息完整，每个条目均为 (姓名, 职称, 工作单位)，不完整的条目将被忽略
#committee(..(
  zh: (
    // 设置 supervisors 为 () 将隐藏指导小组名单
    // supervisors: (),
    supervisors: (
      ("李XX", "教授", "清华大学"),
      ("王XX", "副教授", "清华大学"),
      ("张XX", "助理教授", "清华大学"),
    ),
    // 设置 reviewers 为 () 表示无公开评阅人，等价于 `reviewers: [无（全隐名评阅）]`
    // 如需彻底隐藏公开评阅人名单，可将 reviewers 设置为 none
    reviewers: (),
    // reviewers: (
    //   ("刘XX", "教授", "清华大学"),
    //   ("陈XX", "副教授", "清华大学"),
    //   ("杨XX", "研究员", "中国XXXX科学院XXXXXXX研究所"),
    // ),
    // 设置 defenders 为 (:) 将隐藏答辩委员会名单
    // defenders: (:),
    defenders: (
      // 如下定义的键值会在生成表格时直接使用，可根据需要进行增删，如果为空值将会被自动忽略
      主席: (("赵XX", "教授", "清华大学"),),
      委员: (
        ("刘XX", "教授", "清华大学"),
        ("杨XX", "研究员", "中国XXXX科学院XXXXXXX研究所"),
      ),
      秘书: (("吴XX", "助理研究员", "清华大学"),),
    ),
  ),
  en: (
    supervisors: (
      ("Li XX", "Professor", "Tsinghua University"),
      ("Wang XX", "Associate Professor", "Tsinghua University"),
      ("Zhang XX", "Assistant Professor", "Tsinghua University"),
    ),
    reviewers: (),
    defenders: (
      Chair: (("Zhao XX", "Professor", "Tsinghua University"),),
      Members: (
        ("Liu XX", "Professor", "Tsinghua University"),
        ("Yang XX", "Research Professor", "Institute XXXXXXX, Chinese Academy of Sciences"),
      ),
      Secretary: (("Wu XX", "Assistant Research Professor", "Tsinghua University"),),
    ),
  ),
).at(config.lang))

// 授权页
#copyright()

/// ------------ ///
/// Front Matter ///
/// ------------ ///
#show: it => front-matter(it)

// 中文摘要
// 默认情况下会将中文关键词和摘要内容嵌入到 PDF 中，设置 embeded 为 false 可禁用该行为
#abstract(keywords: ("关键词 1", "关键词 2", "关键词 3", "关键词 4", "关键词 5"))[
  论文的摘要是对论文研究内容和成果的高度概括。摘要应对论文所研究的问题及其研究目的进行描述，对研究方法和过程进行简单介绍，对研究成果和所得结论进行概括。摘要应具有独立性和自明性，其内容应包含与论文全文同等量的主要信息。
  使读者即使不阅读全文，通过摘要就能了解论文的总体内容和主要成果。

  论文摘要的书写应力求精确、简明。切忌写成对论文书写内容进行提要的形式，尤其要避免“第 1 章……；第 2 章……；……”这种或类似的陈述方式。

  关键词是为了文献标引工作、用以表示全文主要内容信息的单词或术语。 关键词不超过 5 个，每个关键词中间用分号分隔。
]

// 英文摘要
#abstract-en(keywords: ("Keyword 1", "Keyword 2", "Keyword 3", "Keyword 4", "Keyword 5"))[
  An abstract of a dissertation is a summary and extraction of research work and
  contributions. Included in an abstract should be description of research topic
  and research objective, brief introduction to methodology and research
  process, and summary of conclusion and contributions of the research. An
  abstract should be characterized by independence and clarity and carry
  identical information with the dissertation. It should be such that the
  general idea and major contributions of the dissertation are conveyed without
  reading the dissertation.

  An abstract should be concise and to the point. It is a misunderstanding to make an abstract an outline of the dissertation and words “the first chapter”, “the second chapter” and the like should be avoided in the abstract.

  Keywords are terms used for indexing and should be separated with semi-colons.
]

// 目录
#outline-wrapper()

// 总清单
// #master-list()

// 插图和附表清单
// #figure-table-list()

// 插图清单
#figure-list()

// 附表清单
#table-list()

// 公式清单
// #equation-list()

// 符号表
// 建议按符号、希腊字母、缩略词等部分编制，每一部分按首字母顺序排序。
#notation(include config.lang + "/notation.typ")

/// ----------- ///
/// Main Matter ///
/// ----------- ///
#show: it => main-matter(it)

#include config.lang + "/chap01.typ"
#include config.lang + "/chap02.typ"
#include config.lang + "/chap03.typ"
#include config.lang + "/chap04.typ"

/// ----------- ///
/// Back Matter ///
/// ----------- ///
#show: it => back-matter(it)

// Typst 使用 CSL 样式来处理参考文献，但由于 CSL 样式自身约束性有限
// 因而模板对 gb-7714-2015-numeric 进行了一定的修改
// 中英双语参考文献，默认使用 gb-7714-2015-numeric 样式，设置 style 以切换样式
// #bilingual-bibliography(style: "gb-7714-2015-author-date")
// 除了内置的样式外，style 也接受 CSL 路径，相关内容请参考 Typst 的官方文档
#bilingual-bibliography()

// 手动应用双面打印布局，仅在双面打印模式生效
// 此处仅供示意，如果不需要的话，可自行删除
#use-twoside()

#include config.lang + "/appendix.typ"

// 致谢
#acknowledge(include config.lang + "/acknowledgements.typ")

// 声明页
// 对于本科生和硕士生及以上会应用不同的样式，也可以自定义输入内容
#declaration()
// 涉密论文请启用 confidential 选项，适用于硕士生及以上
// #declaration(confidential: true)
// 使用自定义正文内容
// #declaration(body: [这是一段声明内容。])

// 个人简历、在学期间完成的相关学术成果说明页，没有相关内容请删除本章节。
#achievement(..(
  zh: (
    // 个人简历仅适用于研究生及以上，本科生不会显示此部分
    resume: [
      197×年××月××日出生于四川××县。

      1992年9月考入××大学化学系××化学专业，1996年7月本科毕业并获得理学学士学位。

      1996年9月免试进入清华大学化学系攻读××化学博士至今。
    ],
    paper: [
      1. *Yang Y*, Ren T L, Zhang L T, et al. Miniature microphone with silicon- based ferroelectric thin films[J]. Integrated Ferroelectrics, 2003, 52:229-235.
      2. *杨轶*, 张宁欣, 任天令, 等. 硅基铁电微声学器件中薄膜残余应力的研究[J]. 中国机械工程, 2005, 16(14):1289-1291.
      3. *杨轶*, 张宁欣, 任天令, 等. 集成铁电器件中的关键工艺研究[J]. 仪器仪表学报, 2003, 24(S4):192-193.
      4. *Yang Y*, Ren T L, Zhu Y P, et al. PMUTs for handwriting recognition. In press[J]. (已被Integrated Ferroelectrics录用)
    ],
    patent: [
      5. 胡楚雄, 付宏, 朱煜, 等. 一种磁悬浮平面电机: ZL202011322520.6[P]. 2022-04-01.
      6. REN T L, YANG Y, ZHU Y P, et al. Piezoelectric micro acoustic sensor based on ferroelectric materials: No.11/215, 102[P]. (美国发明专利申请号.)
    ],
  ),
  en: (
    resume: [
      Born in a county in Sichuan Province on Month ×, 197×.

      Entered the Department of Chemistry of ×× University in September 1992, majoring in ×× Chemistry, and graduated with a Bachelor of Science degree in July 1996.

      Entered the Department of Chemistry of Tsinghua University in September 1996 as a doctoral candidate in ×× Chemistry without examination, and is still pursuing the doctorate.
    ],
    paper: [
      1. *Yang Y*, Ren T L, Zhang L T, et al. Miniature microphone with silicon- based ferroelectric thin films[J]. Integrated Ferroelectrics, 2003, 52:229-235.
      2. *杨轶*, 张宁欣, 任天令, 等. 硅基铁电微声学器件中薄膜残余应力的研究[J]. 中国机械工程, 2005, 16(14):1289-1291.
      3. *杨轶*, 张宁欣, 任天令, 等. 集成铁电器件中的关键工艺研究[J]. 仪器仪表学报, 2003, 24(S4):192-193.
      4. *Yang Y*, Ren T L, Zhu Y P, et al. PMUTs for handwriting recognition. In press[J]. (已被Integrated Ferroelectrics录用)
    ],
    patent: [
      5. 胡楚雄, 付宏, 朱煜, 等. 一种磁悬浮平面电机: ZL202011322520.6[P]. 2022-04-01.
      6. REN T L, YANG Y, ZHU Y P, et al. Piezoelectric micro acoustic sensor based on ferroelectric materials: No.11/215, 102[P]. (美国发明专利申请号.)
    ],
  ),
).at(config.lang))

// 综合论文训练记录表，仅适用于本科生的综合论文训练
// 此部分内容没有固定格式要求，以下内容仅供参考
#record-sheet(
  // 补充学生基本信息
  info: (student-id: "2022000000", class: "××××××"),
  // 主要内容以及进度安排
  content: [
    #v(2em)

    *主要内容*：针对……问题，通过……方法/实验，提出了……，实现了……，验证了……；

    *进度安排*：2024年11月～12月，完成文献调研与开题报告撰写；2025年1月～3月，完成实验设计与数据收集；2025年4月～5月，完成数据分析与论文撰写；2025年6月，完成论文修改与答辩准备。
  ],
  // 中期检查评语
  mid-term-comment: [
    论文提出了……
  ],
  // 指导教师评语
  instructor-comment: [
    论文提出了……
  ],
  // 评阅人评语
  reviewer-comment: [
    论文提出了……
  ],
  // 答辩委员会评语
  defense-comment: [
    论文提出了……
  ],
)

// 指导教师评语，仅适用于研究生及以上
#comments(include config.lang + "/comments.typ")

// 答辩委员会决议书，仅适用于研究生及以上
#resolution(include config.lang + "/resolution.typ")

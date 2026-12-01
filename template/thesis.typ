#!/usr/bin/env -S typst c
// #import "@preview/tntt:0.6.0" as tntt
#import "../src/lib.typ" as tntt

#let (
  ..config,
  meta,
  doc,
  front-matter,
  main-matter,
  back-matter,
  cover,
  cover-en,
  copyright,
  abstract,
  abstract-en,
  outline-wrapper,
  bilingual-bibliography,
  acknowledge,
  declaration,
) = tntt.define-config(
  // 论文语言 / Thesis language: "zh" or "en".
  // The CLI can override this with `--input lang=en`.
  lang: "zh",
  // `auto` selects "cn" for Chinese and "us" for English.
  region: auto,
  // 学位层级 / Degree: "bachelor", "master", "doctor", or "postdoc".
  degree: "postdoc",
  degree-type: "academic",
  // Anonymous review hides author information and applicable back matter.
  anonymous: false,
  // Enable this for a thesis intended for two-sided printing.
  twoside: false,
  // This information is also written to the PDF metadata.
  info: (
    title: "论文题目",
    author: "作者姓名",
    date: datetime.today(),
  ),
  // Keep bibliography files next to the entrypoint or update this path.
  bibliography: read("main.bib"),
  fonts: "windows",
)

#show: it => meta(it)

#cover(info: (
  // 博士后研究报告专用信息 / Postdoc report fields.
  clc: "分类号",
  udc: "UDC",
  id: "编号",
  secret: "",
  discipline-1: "流动站（一级学科）名称",
  discipline-2: "专业（二级学科）名称",
  start-date: datetime(year: 2024, month: 7, day: 1),
  end-date: datetime(year: 2026, month: 6, day: 30),
  title-en: "Postdoctoral Research Report Title",
  // 研究生/本科生封面信息 / Graduate and bachelor cover fields.
  department: "院系名称",
  major: "学科名称",
  degree-name: "工学硕士",
  supervisor: ("导师姓名", "教授"),
))

// 博士后使用中文封面和题名页，英文封面为空操作。
// For postdoc, `cover` also emits the Chinese title page; this call is a no-op.
#cover-en(info: (
  title: "Thesis Title",
  author: "Author Name",
  major: "Discipline",
  degree-name: "Master of Engineering",
  supervisor: ("Professor Name",),
  co-supervisor: (),
))

#show: it => doc(it)

#copyright()

#show: it => front-matter(it)

#abstract(keywords: ("关键词一", "关键词二"))[
  中文摘要概括论文的问题、方法、主要结果和结论。
]

#abstract-en(keywords: ("keyword one", "keyword two"))[
  The abstract states the problem, method, principal results, and conclusion.
]

#outline-wrapper()

#show: it => main-matter(it)

= 引言

在此撰写论文正文，并使用标签引用文献 @knuth1984。

#show: it => back-matter(it)

#bilingual-bibliography(full: false)

#acknowledge[在此感谢对本研究提供帮助的个人和机构。]

#declaration()

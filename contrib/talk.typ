#import "@preview/touying:0.8.0": *
#import themes.dewdrop: *
#import "@preview/lilaq:0.6.0" as lq

#let cern-neutral = rgb("7f7f89")
#let cern-primary = rgb("0033a0")
#let cern-secondary = rgb("61c5d3")
#let cern-tertiary = rgb("e15e32")
#let cern-foreground = rgb("2f2f2f")
#let cern-border = rgb("bebec8")

#let conf(
  title: none,
  desc: none,
  author: "清华大学 TUNA 协会",
  doc,
) = {
  show figure.where(kind: table): set block(breakable: true)
  set table(stroke: none, inset: 0.35em)
  show table: set text(size: 0.8em)
  show table.cell.where(y: 0): strong
  set grid(gutter: 1.5em, align: left + top)
  set math.equation(numbering: none)
  set outline(depth: 1)

  show lq.selector(lq.diagram): set text(0.75em)
  show: lq.set-diagram(
    fill: none,
    xaxis: (subticks: 4, mirror: (ticks: true, tick-labels: false)),
    yaxis: (subticks: 4, mirror: (ticks: true, tick-labels: false)),
  )
  show: lq.set-grid(stroke: none)
  show: lq.set-spine(stroke: black + 0.8pt)
  show: lq.set-legend(stroke: none, fill: none, radius: 0pt, pad: 0.3em)

  show: dewdrop-theme.with(
    navigation: none,
    config-info(
      title: title,
      subtitle: desc,
      date: datetime.today(),
      author: author,
    ),
    config-colors(
      neutral: cern-neutral,
      primary: cern-primary,
      secondary: cern-secondary,
      tertiary: cern-tertiary,
    ),
    config-methods(
      cover: utils.alpha-changing-cover.with(alpha: 15%),
    ),
    config-common(
      new-section-slide-fn: new-section-slide.with(depth: 1),
    ),
  )

  set par(justify: false)
  show heading.where(level: 1): set text(fill: cern-primary)
  show heading.where(level: 2): set text(fill: cern-primary.darken(15%))
  show heading.where(level: 3): set text(fill: cern-secondary.darken(35%))
  set list(
    marker: (
      text(fill: cern-primary)[•],
      text(fill: cern-secondary.darken(20%))[‣],
      text(fill: cern-tertiary)[-],
    ),
  )
  show link: set text(fill: cern-primary)
  show ref: set text(fill: cern-primary)
  show strong: set text(fill: cern-tertiary.darken(10%))
  show quote: set block(
    fill: cern-primary.lighten(92%),
    stroke: cern-primary.lighten(55%),
  )
  show raw.where(block: false): set text(fill: cern-primary.darken(25%))
  show raw.where(block: true): set block(
    fill: cern-neutral.lighten(88%),
    stroke: cern-border,
    inset: 0.55em,
    radius: 2pt,
    width: 100%,
  )
  show raw: set text(
    size: 0.78em,
    font: ("DejaVu Sans Mono", "Noto Sans Mono CJK SC"),
  )
  show figure.caption: set text(fill: cern-neutral.darken(20%))
  set text(
    size: 17pt,
    weight: "medium",
    fill: cern-foreground,
    lang: "zh",
    region: "CN",
    font: (
      "Libertinus Serif",
      "AR PL UKai TW MBE",
    ),
  )
  show math.equation: set text(font: "TeX Gyre Pagella Math")

  title-slide()
  doc
}

#show: conf.with(
  title: [如何使用 Typst 排版论文],
  desc: [基于 thuthesis-typst (TnTT) 清华大学学位论文模板],
)

== 关于

- 源码仓库: https://github.com/tuna/thuthesis-typst
- 参考来源:
  - TUNA 图书馆 LaTeX 讲座 (`thulib-latex-talk`)
  - `thuthesis-typst` 示例文档 (`template/thesis.typ`) 与排版层级图解
    (`tutorial.typ`)
  - Typst 官方文档: https://typst.app/docs
- 当前模板版本: `@preview/tntt:0.6.0` (要求 Typst `0.15.1`)
- 许可证: 模板源码采用 MIT 许可证, 校徽与校名图形为清华大学注册商标,
  仅限本模板使用

== 目录

+ *简介*: Typst 基础概念, 排版示例, 在线与本地安装, 编辑器配置
+ *学术论文排版*: 语法模式, 编译, 公式, 结构与引用, 图表, 参考文献, 生态包与模板
+ *学位论文排版*: `thuthesis-typst` (TnTT) 获取, 配置选项, 封面, 数学,
  文献与排错
+ *总结*: 常见困惑, 学习资源, 使用经验, Git 版本管理与社区求助

= 简介

== 什么是 Typst

#pause

Typst 是一种纯文本格式的标记与排版语言 (markup language),
通过增量编译生成高质量排版文档.

#strike[写论文的时候必须要用]

== Typst 与 LaTeX

- *Typst*:
  - 由 Laurenz Madje 和 Martin Haug 于 2019 年起开发, 使用 Rust 编写, 2023
    年开源
  - 结合轻量标记语法与内置脚本能力, 毫秒级增量编译, 原生支持 Unicode 与 OpenType
    字体
  - 单一可执行文件, 扩展包托管在 Typst Universe (`@preview/...`),
    按需自动下载缓存
- *与 LaTeX 的关系*:
  - LaTeX (基于高德纳 1978 年开发的 TeX 与 Leslie Lamport 的宏格式)
    是学术排版的传统标准
  - Typst 继承了内容与样式分离的排版理念与数学排版能力,
    同时大幅降低了环境安装与宏编程门槛
  - 清华大学学位论文模板对应关系: LaTeX 为 `ThuThesis`, Typst 为
    `thuthesis-typst` (`tntt`)

== 和 Word 的对比

Microsoft Word 是所见即所得 (WYSIWYG) 文字处理软件; Typst 以纯文本为输入,
编译输出稳定, 同时通过增量编译提供实时预览.

- 特别擅长: 数学公式, 段落与版面控制, 图片表格自动编号与定位
- 文档结构作为一等公民: 内部交叉引用, 参考文献引用, 目录与图表目录自动生成
- 输出稳定, 不易因局部修改破坏全局排版效果
- 纯文本便于 Git 版本管理与多人协作, 自由开源免费

== Typst 排版举例: 公式

无编号公式:

$
  cal(F)(xi) = integral_(-infinity)^infinity f(x) upright(e)^(-upright(j) 2 pi xi x) dif x
$

多行多列对齐公式:

#block[
  #set math.equation(numbering: "(1)")
  $
       y & = d                       & quad z & = 1 \
       y & = c x + d                 & quad z & = x + 1 \
    y_12 & = b x^2 + c x + d         & quad z & = x^2 + x + 1 \
    y(x) & = a x^3 + b x^2 + c x + d & quad z & = x^3 + x^2 + x + 1
  $
]

== Typst 排版举例: 图形与图表

Typst 可直接调用 `lilaq`, `cetz`, `fletcher`
等包在文档中内联绘制科学图表与矢量图, 与正文字体保持一致.

#let xs = lq.linspace(-3.5, 3.5, num: 120)
#let gauss(x, mu, sig) = (
  (1 / (sig * calc.sqrt(2 * calc.pi)))
    * calc.exp(-0.5 * calc.pow((x - mu) / sig, 2))
)
#let xs2 = lq.linspace(0, 4, num: 80)

#grid(
  columns: 2,
  lq.diagram(
    width: 9.5cm,
    height: 6cm,
    xlabel: [$x$],
    ylabel: [$f(x)$],
    lq.plot(
      xs,
      xs.map(x => gauss(x, 0, 1)),
      mark: none,
      label: [$mu=0, sigma=1$],
    ),
    lq.plot(
      xs,
      xs.map(x => gauss(x, 0, 0.6)),
      mark: none,
      label: [$mu=0, sigma=0.6$],
    ),
    lq.plot(
      xs,
      xs.map(x => gauss(x, 1, 1.2)),
      mark: none,
      label: [$mu=1, sigma=1.2$],
    ),
  ),
  lq.diagram(
    width: 9.5cm,
    height: 6cm,
    xlabel: [$x$],
    ylabel: [$y$],
    lq.plot(xs2, xs2.map(x => 0.8 * x + 0.5), mark: none, label: [线性
      $0.8x + 0.5$]),
    lq.plot(xs2, xs2.map(x => 0.35 * calc.pow(x, 2)), mark: none, label: [二次
      $0.35x^2$]),
  ),
)

== Typst 排版举例: 文档与幻灯片

#grid(
  columns: 2,
  [
    === 学术文档与学位论文
    - 完整支持多级标题, 目录, 图表目录, 符号对照表
    - 页眉页脚, 页内脚注, 双面打印空白页控制
    - 原生 BibLaTeX 与 CSL 参考文献排版
    - 支持学术期刊 (IEEE, ACM) 与高校学位论文模板 (`tntt`)
  ],
  [
    === 幻灯片演示
    - 使用 `touying` 或 `polylux` 等包编写演示文稿
    - 支持分步展示 (`#pause`), 演讲者备注与多种主题
    - 数学公式, 代码块, 科学绘图与论文源码可直接复用
    - 本幻灯片即使用 `touying` 的 `dewdrop` 主题排版
  ],
)

== 使用在线协作平台

- *Typst Webapp*: https://typst.app/
  - 免去本地安装与升级, 浏览器内毫秒级实时预览
  - 支持多人实时协作与评论
  - 在仪表板点击 "Start from template" 搜索 `tntt` 即可一键创建清华论文项目
- 中文排版与字体说明:
  - Webapp 默认未预装论文所需中文字体, 需手动将 `.otf` / `.ttf`
    字体文件上传至项目 (勿上传压缩包), Webapp 会自动识别
- 免费版在项目数量与协作者人数上有一定限制, 离线编译或大项目建议配置本地环境

== 如何安装 Typst

Typst 是单一可执行文件 (体积约数十 MB), 无需下载数 GB 的完整发行版,
第三方包会在编译时按需自动从 Typst Universe 缓存.

- Windows: `winget install --id Typst.Typst` 或下载 GitHub Releases 压缩包
- macOS: `brew install typst`
- Linux:
  - Arch Linux: `pacman -S typst`
  - Nixpkgs: `nixpkgs.typst` (本仓库提供 `flake.nix`, 运行 `nix develop`
    即可进入完整环境)
  - 通用方式: `cargo install typst-cli` 或下载官方预编译二进制
- 注意: Typst 仍在快速迭代, `thuthesis-typst` 追踪最新稳定版 (当前要求
  `0.15.1`), 请尽量使用最新版本

== 编辑器配置

- 推荐组合: *VS Code + Tinymist* 插件
  - Tinymist 提供语言服务 (LSP), 实时预览, 正反向跳转, 补全与符号提示
  - 其他通用编辑器 (Neovim, Vim, Emacs, Zed) 同样可接入 Tinymist
- 在 VS Code 中配置本地字体目录 (`.vscode/settings.json`):

```json
{
  "tinymist.fontPaths": [
    "${workspaceFolder}/fonts"
  ]
}
```

== Hello Typst!

- 创建 `hello.typ`, 写入以下内容 (文件名建议使用英文, 注意路径大小写):

```typ
#set text(lang: "zh", region: "CN", font: ("Libertinus Serif", "Noto Serif CJK SC"))
Typst 你好!
```

- 在终端运行 `typst compile hello.typ` (或 `typst watch hello.typ` 持续监听),
  即可生成 `hello.pdf`
- 跨平台字体提示:
  - Windows 常用中易字体 (`SimSun`, `SimHei`, `KaiTi`, `FangSong`)
  - macOS 常用 `Songti SC`, `Heiti SC`, `Kaiti SC`, `Fangsong SC`
  - Linux 常用开源字体 `FandolSong` / `Noto Serif CJK SC`, 可用 `typst fonts`
    查看可用字体

= 学术论文排版

== 编译器与三种模式

- *单一引擎与原生输出*: Typst 不再区分 pdfTeX / XeTeX / LuaTeX 与 plain TeX /
  LaTeX, 单一编译器原生支持 Unicode, OpenType 字体与 PDF / SVG / PNG 输出
- *三种语法模式*:
  - *标记模式 (Markup)*: 默认模式, 直接书写正文, 标题 (`=`), 列表 (`-`, `+`),
    强调 (`*...*`, `_..._`)
  - *数学模式 (Math)*: 用 `$...$` 进入, 专用于公式排版
  - *代码模式 (Code)*: 用 `#` 进入, 调用函数, 定义变量, 编写条件/循环与 `set` /
    `show` 规则

== 编译与命令行

- Typst Webapp / Tinymist: 编辑时自动增量编译并刷新预览
- 本地命令行常用命令:
  - `typst compile main.typ` (简写 `typst c main.typ`): 编译生成 `main.pdf`
  - `typst watch main.typ` (简写 `typst w main.typ`): 监听改动并自动重编译
  - `typst fonts`: 列出系统与 `--font-path` 中可用的全部字体
- 常用编译选项:
  - `--font-path <目录>`: 指定附加字体目录
  - `--root <目录>`: 指定项目根目录 (跨目录引用文件时使用)
  - `--input key=val`: 向文档传入参数, 代码中通过 `sys.inputs` 读取
- 无需多次手动编译: Typst 自动完成目录, 页码与交叉引用的多轮收敛, 不需要
  `latexmk`

== 文件结构

Typst 没有 `\begin{document}` 的硬分割, 通常在文件顶部通过 `#import`, `#set`,
`#show` 配置页面与样式, 随后直接书写正文或用 `#include` 引入章节文件.

```typ
#import "@preview/tntt:0.6.0" as tntt

#set page(paper: "a4")
#set text(lang: "zh", region: "CN", size: 12pt)
#set heading(numbering: "1.1")

= 引言
这里是正文内容.

#include "chap01.typ"
```

== 函数与样式规则 (`set` / `show`)

- *函数调用*: `#函数名(命名参数: 值)[内容块]`
  - `#emph[强调内容]` $arrow.r$ _强调内容_
  - `#footnote[脚注说明]` 在页底生成脚注
- *`set` 规则*: 集中设置某类元素的默认参数

```typ
#set par(first-line-indent: 2em)
#set heading(numbering: "1.1")
```

- *`show` 规则*: 重定义元素外观, 或将整篇文档交给模板函数

```typ
#show link: set text(fill: blue)
#show: doc // 将后续整篇文档传入模板函数 doc
```

== Typst 数学公式 (示例)

#grid(
  columns: 2,
  [
    ```typ
    这是一个行内公式: $V = 4/3 pi r^3$

    这是一个行间公式:
    $ V = 4/3 pi r^3 $

    #set math.equation(numbering: "(1)")
    $ V = 4/3 pi r^3 $ <eq:vsphere>
    @eq:vsphere 是一个带编号公式.
    ```
  ],
  [
    这是一个行内公式: $V = 4/3 pi r^3$

    这是一个行间公式:
    $ V = 4/3 pi r^3 $

    #block[
      #counter(math.equation).update(0)
      #set math.equation(numbering: "(1)")
      $ V = 4/3 pi r^3 $ <eq:vsphere-demo>
      @eq:vsphere-demo 是一个带编号公式.
    ]
  ],
)

== Typst 数学公式 (语法与符号)

- 数学模式规则 (全部内置, 无需引入 `amsmath`):
  - `$...$` 紧贴首尾为*行内公式*; `$ ... $` 首尾保留空格为*行间公式*
  - 分数直接写 `a/b`, 上下标 `x_i^2`, 求和 `sum_(i=1)^n`, 积分 `integral_a^b`
  - 多行公式直接用 `\` 换行, `&` 对齐, 不需要单独切换 `align` 环境
- 寻找符号与迁移:
  - 官方符号文档: https://typst.app/docs/reference/symbols/sym/
  - 手写符号识别: Detypify (https://detypify.quarticcat.com/)
  - 编辑器 Tinymist 内置符号补全; 旧 LaTeX 公式可借助 `mitex` 包辅助迁移

== 现代数学输入与符号风格

Typst 原生基于 Unicode Math, 既可直接输入 Unicode 符号 (`∫`, `∞`, `α`, `≤`),
也可使用简短英文名; 字体变体 (`bold`, `upright`, `cal`, `bb`) 全部内置.

#grid(
  columns: 2,
  [
    ```typ
    $
      F(s) &= ∫_0^∞ upright(e)^(-s t) f(t) dif t \
      bold(B) &= mu_0 (bold(M) + bold(H))
    $

    $
      bold(beta) &= beta bold(I) \
      bold(a) &= a bold(I)
    $
    ```
  ],
  [
    $
         F(s) & = integral_0^infinity upright(e)^(-s t) f(t) dif t \
      bold(B) & = mu_0 (bold(M) + bold(H))
    $

    $
      bold(beta) & = beta bold(I) \
         bold(a) & = a bold(I)
    $
  ],
)

== 层次与目录生成

用 `=` 的个数表示标题层级, `#outline()` 自动生成带超链接的目录 (无需引入
`hyperref`).

#grid(
  columns: 2,
  [
    ```typ
    #set heading(numbering: "1.1")
    #outline()

    = 支持向量机
    == 支持向量机简介
    === 支持向量机的历史
    ==== 支持向量机的诞生
    ```
  ],
  [
    *目录*

    1 支持向量机 \
    1.1 支持向量机简介 \
    1.1.1 支持向量机的历史 \
    1.1.1.1 支持向量机的诞生
  ],
)

== 交叉引用

- 给标题, 图表或公式附加标签: `<label-name>`
- 在正文中引用: `@label-name` (自动附带编号前缀并生成 PDF 超链接)

#grid(
  columns: 2,
  [
    ```typ
    = Introduction
    See @sec:methodology.

    == Background <sec:intro-bg>

    = Methodology <sec:methodology>
    See @sec:intro-bg.
    ```
  ],
  [
    *1 Introduction* \
    See Section 2.

    *1.1 Background*

    *2 Methodology* \
    See Section 1.1.
  ],
)

== 有序列表, 无序列表与术语列表

通过 `-` (无序), `+` (有序), `/ 术语: 说明` (术语列表) 与缩进实现自然嵌套.

#grid(
  columns: 2,
  [
    ```typ
    + Typst 好处都有啥
      / 好用: 实时预览编译快
      / 好看: 排版规范统一
      / 开源: 社区生态活跃
    + 还有呢?
      - 语法简洁直观
      - 单一程序免折腾
    ```
  ],
  [
    + Typst 好处都有啥
      / 好用: 实时预览编译快
      / 好看: 排版规范统一
      / 开源: 社区生态活跃
    + 还有呢?
      - 语法简洁直观
      - 单一程序免折腾
  ],
)

== 交叉引用与插入插图

使用 `#figure` 包裹 `image(...)` 并附带 `caption` 与标签 `<fig:...>`
即可编号和引用.

#grid(
  columns: 2,
  [
    ```typ
    实验曲线请参见 @fig:curve.

    #figure(
      image("fig/curve.pdf", width: 80%),
      caption: [示例实验曲线],
    ) <fig:curve>
    ```
  ],
  [
    实验曲线请参见 @fig:curve-demo.

    #let tx = lq.linspace(0, 6.28, num: 60)
    #figure(
      lq.diagram(
        width: 8cm,
        height: 4cm,
        xlabel: [$t$],
        ylabel: [$sin t$],
        lq.plot(tx, tx.map(calc.sin), mark: none),
      ),
      caption: [示例实验曲线],
    ) <fig:curve-demo>
  ],
)

== 交叉引用与插入表格

#grid(
  columns: 2,
  [
    ```typ
    #figure(
      table(
        columns: 2,
        table.hline(),
        table.header([编号], [含义]),
        table.hline(stroke: 0.5pt),
        [1], [第一],
        [2], [第二],
        table.hline(),
      ),
      caption: [编号与含义],
    ) <tab:number>
    详见 @tab:number.
    ```
  ],
  [
    #figure(
      table(
        columns: 2,
        table.hline(),
        table.header([编号], [含义]),
        table.hline(stroke: 0.5pt),
        [1], [第一],
        [2], [第二],
        table.hline(),
      ),
      caption: [编号与含义],
    ) <tab:number-demo>

    详见 @tab:number-demo.
  ],
)

== 表格绘制与数据驱动

- 内置 `table` 完整支持学术表格需求, 无需拼装 `booktabs`, `longtable`,
  `multirow`:
  - `table.hline()` 绘制三线表横线
  - `table.header(...)` / `table.footer(...)` 在跨页长表格中自动重复表头与表尾
  - `table.cell(colspan: 2, rowspan: 2)[...]` 合并单元格
- *数据驱动*: 可直接读取 `csv("data.csv")` 或 `json("data.json")` 动态渲染表格,
  避免手工抄录数据出错
- 复杂静态表格也可由 Python / R 脚本导出或使用在线表格工具生成 Typst 代码

== 浮动体

- 图片和表格尺寸较大时, 若当前页剩余空间不足, 固定排入容易在页面底部留下大块空白
- 在 `#figure` 中设置 `placement: auto` (或 `top`, `bottom`) 启用浮动定位:

```typ
#figure(
  image("fig/result.pdf", width: 85%),
  placement: auto,
  caption: [实验结果对比],
) <fig:result>
```

- 避免在正文中使用 "上图", "下图" 等相对位置描述, 统一使用交叉引用 `@fig:result`
- 论文规范: 图题置于图下方, 表题置于表上方 (`thuthesis-typst` 已自动按 `kind`
  设定)

== 作图与插图

- 外部绘图工具:
  - 科学绘图: Python `matplotlib`, R, `Plots.jl`, MATLAB, Mathematica
  - 矢量示意: Inkscape, diagrams.net, Adobe Illustrator, Visio
- Typst 内联绘图包:
  - `cetz` (对应 TikZ), `lilaq` (对应 pgfplots), `fletcher` (流程图与交换图)
- 插图格式建议:
  - *矢量图*: `.svg` 或 `.pdf` (Typst 原生支持 SVG 与 PDF; 插入 PDF
    默认取第一页)
  - *位图*: 照片用 `.jpg`, 截图或线图用无损 `.png`
  - 不再使用 `.eps` 与 `.bmp`

== 引用和参考文献

#grid(
  columns: 2,
  [
    - Typst 原生读取 BibLaTeX (`.bib`) 与 Hayagriva (`.yml`) 文献数据库, 通过
      CSL 样式文件格式化引用与文献列表
    - 获取 `.bib` 条目:
      - Zotero (配合 Better BibTeX), Mendeley, JabRef, NoteExpress 导出
      - Google Scholar, ACM DL, MathSciNet 等数据库导出
      - 不建议纯手工编写
  ],
  [
    ```bibtex
    @article{mellinger1996laser,
      author  = {Mellinger, A and Vidal, C R
                 and Jungen, {Ch}},
      title   = {Laser reduced fluorescence
                 study of the CO Rydberg series},
      journal = {J Chem Phys},
      year    = {1996},
      volume  = {104},
      pages   = {8913--8921},
    }
    ```
  ],
)

正文中使用 `@key` 或 `#cite(<key>)` 引用, 文末调用 `#bibliography("main.bib")`
(在 `thuthesis-typst` 中调用 `#bibliography-thu(...)`).

== Typst 常用语法与函数速查

#table(
  columns: 4,
  table.hline(),
  table.header([标记 / 函数], [作用], [标记 / 函数], [作用]),
  table.hline(stroke: 0.5pt),
  [`=`, `==`, `===`], [章, 节, 小节标题], [`#outline()`], [自动生成目录],
  [`*粗体*` / `_斜体_`], [加粗与强调], [`#footnote[...]`], [页内脚注],
  [`` `code` ``], [行内代码原样输出], [`#link("url")[...]`], [超链接],
  [`-` / `+` / `/ k: v`],
  [无序, 有序, 术语列表],
  [`#figure(..., caption: [...])`],
  [图表环境与题注],
  [`$...$` / `$ ... $`], [行内与行间公式], [`#image("path")`], [插入图片],
  [`<label>` / `@label`], [标签与交叉引用], [`#table(columns: n, ...)`], [表格],
  [`#cite(<key>)`], [参考文献引用], [`#set` / `#show`], [全局样式与模板规则],
  table.hline(),
)

== Typst Universe 生态包推荐 (先读文档后使用)

Typst 已内置数学, 表格, 交叉引用, 超链接, 颜色, 代码高亮, 文献管理与 Unicode
字体支持; 按需从 `@preview/...` 引入扩展包即可:

#grid(
  columns: 3,
  [
    - *数学与单位*
      - `physica` (物理数学简写)
      - `unify` (物理量与单位, 类似 `siunitx`)
      - `theorion` (定理环境)
      - `mitex` (LaTeX 公式兼容)
  ],
  [
    - *绘图与图表*
      - `cetz` (通用矢量绘图)
      - `lilaq` (科学统计绘图)
      - `fletcher` (流程图与交换图)
      - `subpar` (子图编号)
  ],
  [
    - *代码, 演示与论文*
      - `codly` (代码块增强)
      - `lovelace` / `algorithmic` (伪代码)
      - `touying` / `polylux` (幻灯片)
      - `tntt` (清华大学学位论文模板)
  ],
)

== 自定义函数

用 `#let` 定义可复用函数, 替代 LaTeX 中的 `\newcommand`:

#let todo(body) = text(fill: cern-tertiary, weight: "bold")[TODO: #body]

#grid(
  columns: 2,
  [
    ```typ
    #let todo(body) = text(
      fill: rgb("e15e32"),
      weight: "bold",
    )[TODO: #body]

    #todo[补充实验误差分析!]
    ```
  ],
  [
    #todo[补充实验误差分析!]
  ],
)

== 模板是什么?

- *模板*:
  - 预先设计好的版式与样式框架
  - 好的模板让作者专注于论文内容, 而非反复调整行距, 缩进与编号
- *再提 Office 与 Word*:
  - 很少有人在 Word 中系统地定义标题样式, 多级编号与题注模板
  - 手工微调往往在修改增删后牵一发而动全身, 令人精疲力竭
  - 理解 Typst 的内容与样式分离思想, 同样有助于更规范地使用 Word

== 论文模板使用流程

- *获取模板*:
  - 命令行一键初始化: `typst init @preview/<模板名>`
  - Typst Webapp: 仪表板 "Start from template" 搜索并创建
  - 直接导入: `#import "@preview/<模板名>:<版本>": *`
- *常见学术模板举例*:
  - IEEE 会议/期刊论文: `typst init @preview/charged-ieee`
  - 高校学位论文: `typst init @preview/tntt` (清华), `modern-nju-thesis` (南大)
- *写作与编译*: 修改示例 `.typ` 文件中的元信息与章节正文, 运行 `typst watch`
  实时预览并输出 PDF

= 学位论文排版

== thuthesis-typst (TnTT) 清华大学学位论文模板

- *项目定位*: `TnTT` (Tntt is Not a Tex Thesis Template for Tsinghua
  university), 由 TUNA 维护的基于 Typst 的*非官方*清华大学综合性学位论文模板
- 移植自南京大学 `modern-nju-thesis`, 版式对齐 `ThuThesis` (XeLaTeX)
  及清华大学学位论文写作指南
- 当前版本: `@preview/tntt:0.6.0` (要求 Typst `0.15.1`)
- 支持范围:
  - 学位类型: 本科 (`bachelor`), 硕士 (`master`), 博士 (`doctor`), 博士后
    (`postdoc`)
  - 学位性质: 学术型 (`academic`), 专业型 (`professional`)
  - 扩展模式: 开题报告 (`proposal`), 英文论文 (`english`), 苏世民书院
    (`schwarzman`), 盲审模式 (`anonymous`)

== 获取与构建 thuthesis-typst

- *方式一: 命令行初始化 (推荐)*
  - `typst init @preview/tntt` 创建基于最新正式版的项目目录
- *方式二: Typst Webapp*
  - 在 https://typst.app/ 搜索 `tntt` 创建项目, 并手动上传中文字体文件
- *方式三: 源码仓库开发版 (需要新特性或参与贡献)*
  - `git clone https://github.com/tuna/thuthesis-typst`, 修改
    `template/thesis.typ`
- *字体与编译*:
  - Nix 用户: `nix develop` 后执行 `just build` 或 `just build english`
  - 非 Nix 用户: `make -C template fonts` 下载 Fandol / XITS / TeX Gyre
    开源字体, 执行 `make -C template` 或
    `typst compile --root . --font-path template/fonts template/thesis.typ`
  - *先读文档*: `README.md`, `tutorial.typ` 与 `template/` 示例文件

== 模板配置选项 (`define-config`)

通过 `define-config(...)` 统一配置, 部分选项可直接用 `--input key=val`
在命令行覆盖:

```typ
#let (meta, cover, cover-en, doc, front-matter, main-matter, ..) = define-config(
  degree: "master",          // bachelor / master / doctor / postdoc
  degree-type: "academic",   // academic / professional
  language: "chinese",       // chinese / english
  twoside: false,            // false 电子版 / true 双面打印版
  anonymous: false,          // true 盲审模式 (隐藏作者与导师信息)
  thesis-type: "thesis",     // thesis / proposal (开题报告)
  style-override: "none",    // none / schwarzman (苏世民书院)
  fonts: "fandol",           // fandol / windows / mac / ubuntu 或自定义字典
  info: ( ... ),
)
```

== 封面与元数据 (`info`)

在 `define-config(info: (...))` 中指定中英文封面信息:

#table(
  columns: 3,
  table.hline(),
  table.header([字段作用], [中文键名], [英文键名]),
  table.hline(stroke: 0.5pt),
  [论文标题 (支持数组分行)], [`title`], [`title-en`],
  [作者姓名], [`author`], [`author-en`],
  [申请学位类型], [`degree-name` (`degree-category`)], [`degree-name-en`],
  [院系名称], [`department`], [`department-en`],
  [学科 / 专业], [`major` (`discipline`)], [`major-en`],
  [专业领域 (专硕/专博)], [`professional-field`], [`professional-field-en`],
  [导师 / 副导师 / 联合导师],
  [`supervisor` / `associate-supervisor` / `co-supervisor`],
  [对应加 `-en`],
  [日期, 学号, 密级],
  [`date`, `student-id`, `secret-level`, `secret-year`],
  [共用],
  [博后专用字段], [`clc`, `udc`, `id`, `start-date`, `end-date`], [共用],
  table.hline(),
)

== 论文整体结构 (`template/thesis.typ`)

`template/thesis.typ` 将论文划分为清晰的模块, 按顺序组装即可:

```typ
#show: meta
#cover()
#cover-en()
#show: doc

#committee[ ... ]
#copyright() // 签字扫描页可传 file: read("fig/scan-copyright.pdf", encoding: none)
#front-matter[ #abstract[ ... ] #outline-wrapper() #figure-list() #table-list() ]
#main-matter[
  #include "writing.typ" // ...
  #bibliography-thu(read("main.bib", encoding: none))
]
#appendix[ #include "appendix.typ" ]
#back-matter[ #acknowledge(...) #declaration() #achievement[...] #comments(...) ]
```

== 数学排版与定理环境

- 示例文件: `template/mathematics.typ`
- *数学符号风格 (`math-style`)*:
  - 随语言自动选择 `"GB"` (中文, 遵循 GB/T 3102.11: 斜体大写希腊字母,
    正体积分号与偏微分号, 居中省略号, 罗马体实虚部) 或 `"TeX"` (英文), 也支持
    `"ISO"`
  - 数学字体默认 `XITS Math`, 可在 `fonts.Math` 中替换
- *定理与证明环境*:
  - 模板不强制绑定特定定理包, 避免样式冲突
  - 可用少量 Typst 代码自定义 (见 `template/mathematics.typ`), 或引入 `theorion`
    等包统一定义:

#table(
  columns: 6,
  table.hline(),
  table.header(
    [axiom], [theorem], [definition], [proposition], [lemma], [conjecture]
  ),
  table.hline(stroke: 0.5pt),
  [公理], [定理], [定义], [命题], [引理], [猜想],
  [*proof*],
  [*corollary*],
  [*example*],
  [*assumption*],
  [*remark*],
  [*problem*],
  [证明], [推论], [例子], [假设], [注记], [问题],
  table.hline(),
)

== 参考文献与引用

- 示例文件: `template/citations.typ`
- 模板通过 `bibliography-thu` 包装 Typst 原生 BibLaTeX + CSL 排版能力:
  - 需按条目处理中英文双语标识 (或启用 GB/T 7714-2025) 时, 导入 `thuthesis-bib`
    并传入 `define-config(bibliography: thuthesis-bib(read("main.bib")))`
  - 附录可独立调用
    `#bibliography-thu(read("appendix.bib", encoding: none), group: none)`
- 支持两种引用制式:
  - *顺序编码制* (默认): 上标引用 `@key`, 多文献以空格分隔 (`@key1 @key2`)
    自动合并; 作者作正文直接写 `张昆等@key`; 页码紧跟引用 `#cite(<key>)42`
  - *著者-出版年制*: 在 `define-config` 中设置
    `bibliography-style: "author-year"`, 正文标签无需改动, 叙述式引用加
    `#cite(<key>, form: "prose")`

== thuthesis-typst 常见问题与反馈

- 常见问题排查:
  - 无法编译或报错: 先确认 `typst --version` 与 `typst.toml` 要求版本 (`0.15.1`)
    一致, 并更新模板到最新版本
  - 缺字或字体不对: 检查 `fonts` 预设与 `--font-path` / `tinymist.fontPaths`,
    避免使用可变字体 (部分 Noto 可变字体支持有限)
  - 仔细阅读仓库中的 `README.md`, `tutorial.typ` 与 `template/` 下的各章节示例
- 主动提问与反馈:
  - 使用讨论与问答: https://github.com/tuna/thuthesis-typst/discussions
  - 提交 Bug 报告 (附最小可复现示例):
    https://github.com/tuna/thuthesis-typst/issues

= 总结

== 常见 Typst 困惑

- *编译不通过*: 标记模式与代码模式混淆 (漏写 `#`), 括号/引号未配对, 或 Typst
  编译器版本落后于模板要求
- *图表位置变动*: 启用 `placement: auto` 后的浮动调度,
  或块高度超出当页剩余版心自动换页, 属正常排版行为
- *中文字体缺失或回退*: 系统未安装预设字体, 编译时未传 `--font-path`,
  或误用了可变字体
- *参考文献中英文混排异常*: `.bib` 条目缺少 `language` / `langid` 字段, 或未配置
  `thuthesis-bib`
- *关于编译次数*: Typst 自动收敛交叉引用与目录, 单次 `typst compile`
  即可得到完整结果, 无需像 LaTeX 一样反复编译

== 系统学习

- Typst 官方入门教程 (1-2 小时): https://typst.app/docs/tutorial/
- Typst 中文社区导航与文档: https://typst.dev
- Typst Examples Book (实用技巧集):
  https://sitandr.github.io/typst-examples-book/book/
- LaTeX 用户迁移指南: https://typst.app/docs/guides/guide-for-latex-users/
- 仔细阅读 `thuthesis-typst` 的 `README.md` 与 `tutorial.typ` (20 分钟)
- 直接从 `template/thesis.typ` 示例文档入手修改

== 扩展阅读与利用文档

- 官方参考手册 (https://typst.app/docs/reference/):
  - Syntax (语法), Styling (`set` / `show`), Math (数学), Symbols (符号表),
    Bibliography (参考文献)
- Typst Universe 包文档: https://typst.app/universe/
  (每个扩展包均附带说明与最小示例)
- 本地与编辑器工具:
  - `typst --help` / `typst compile --help` 查看命令行选项
  - `typst fonts` 检查本地字体族名称
  - Tinymist 在编辑器内提供悬停文档提示与参数补全

== 一点使用经验

- 不必急着折腾本地环境, 可先在 Typst Webapp 或 `typst init @preview/tntt`
  跑通最小示例
- 注意区分旧版本网文教程: Typst 语法在 `0.11` 到 `0.15` 间持续演进,
  以官方文档和当前版本为准
- 字体一次配好 (推荐使用 `make -C template fonts` 或指定系统预设),
  切忌在正文里到处硬编码字号和对齐
- 坚持内容与样式分离: 集中通过 `set` / `show` 规则定制格式
- 善用 `typst watch` 或 Tinymist 实时预览, 边写边看, 及时缩小排错范围

== Git 版本管理

- 版本管理的必要性:
  - 远离 "初稿, 第二稿, 终稿, 最终不改版" 式文件命名
  - 便于随时回溯历史版本与多人协作审阅
- 基本用法:
  - 跟踪更改: `git init`, `git add`, `git commit`
  - 撤销与回滚: `git reset`, `git revert`
  - 分支与同步: `git branch`, `git switch`, `git rebase`, `git pull`, `git push`
  - 配合 `.gitignore` 忽略生成的 `*.pdf` 与 `fonts/` (Typst 不产生 `.aux` /
    `.log` 等中间文件, 仓库更整洁)
- 在线 Git 托管: GitHub (https://github.com), 清华大学代码托管服务
  (https://git.tsinghua.edu.cn)

== 寻求帮助

- Typst 官方论坛: https://forum.typst.app/
- Typst GitHub Discussions: https://github.com/typst/typst/discussions
- Typst 中文社区 (Typst CN): https://typst.dev
- `thuthesis-typst` 仓库 Discussions 与 Issues
- 搜索引擎 (建议使用英文关键词) 与大语言模型 (LLM) 助手 (注意核对当前 Typst
  版本的语法)

== 相关工具与生态

掌握一种现代排版系统后, 可按需搭配周边工具提高效率:

- *Typst 生态工具*:
  - *Tinymist*: 集 LSP, 实时预览, 导出于一体的编辑器工具链
  - *Typstyle*: Typst 代码格式化工具 (本仓库 `just format` 即调用 `typstyle`)
  - *Pandoc*: 支持 Markdown / LaTeX / Word 与 Typst 之间格式转换
  - *Quarto*: 面向科研写作的出版系统, 支持以 Typst 作为 PDF 后端
- *其他文档排版系统*:
  - *LaTeX / ThuThesis*: 生态成熟且获研究生院官方推荐, 适合已有 `.tex`
    稿件或期刊强制提交 TeX 源码的场景
  - *GNU TeXmacs / LyX*: 所见即所得的科学文档排版工具

== 你也可以帮助

- 错误反馈与改进建议: https://github.com/tuna/thuthesis-typst/issues
- 出力维护: 完善各学位与院系特殊样式, 修复排版细节差异, 提交 Pull Request
- 编写文档, 科普答疑, 分享写作经验
- #strike[来当主讲人]

== 致谢

Thank you! 欢迎提问与交流.

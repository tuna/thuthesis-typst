#import "/src/utils/font.typ": use-size

= 图、表及表达式示例

引用图表时，可以直接使用 `<lab>` 和 `@ref` 来引用，如 @fig-example、@tbl-example 和 @eqt-example。

// 如果偏好 LaTeX/i-figured 风格的引用样式，即使用 `@fig:`, `@tbl:`, `@eqt:`, `@lst:`, `@alg:` 等前缀为引用进行分类，在 `meta` 中启用 `use-latexref` 后也可以使用如下引用形式：@fig:fig-example，@tbl:tbl-example，@eqt:eqt-example，@lst:lst-example，@alg:example-pseudocode。

== 论文中图的示例

图应具有“自明性”，即只看图、图题和图例，不阅读正文，就可理解图意。示例如下：

#figure(
  image("../fig/example-image-a.pdf", width: 9.74cm),
  caption: [不同光源照射30分钟后测定的紫菌样品紫外－可见吸收光谱，此处给出目录跨行后对齐的演示此处给出目录跨行后对齐的演示],
) <fig-example>

@fig-example 为不同光源照射30分钟后测定的紫菌样品紫外－可见吸收光谱#footnote[图题文字要求：图题置于图下方，图题前空两格，图题字号为小五号字，汉字用宋体，外文用Times New Roman体。]。

将一个 `figure` 的类型（`kind`）设置为 `grid` 以将其标记为组图，组图仅适用于多图排列（即 `figure` 类型为 `image`）的情况，*如果组图中涉及其他类型时，不会将其标记为子图处理*。可以正常地引用子图：@subfig-a 和@subfig-b。

#figure(
  grid(columns: (1fr,) * 3, align: horizon)[
    #figure(
      image("../fig/example-image-a.pdf", width: 80%),
      // 仅设置 outlined 为 false 会导致子图编号更新但不再大纲中显示，
      // 设置 numbering 为 none 则进一步不更新图编号
      numbering: none,
      outlined: false,
      caption: [该图不会编入图表目录],
    )
  ][
    #figure(
      block("这是子图示例1", stroke: red + 1pt, inset: 1em),
      caption: [这是子图示例1],
    ) <subfig-a>
  ][
    #figure(
      block("这是子图示例2", stroke: red + 1pt, inset: 1em),
      caption: [这是子图示例2],
    ) <subfig-b>
  ],
  caption: [子图排列示例],
  kind: grid, // 将 kind 设置为 grid 以将其标记为组图
  supplement: [图],
) <fig-subexample>

== 论文中表的示例

表应具有“自明性”。表的编排，一般是内容和测试项目由左至右横读，数据依序竖读。示例如下：

#[
  #set text(size: use-size("五号"))

  #figure(
    table(
      align: (x, y) => { if x == 4 and y >= 1 { left + horizon } else { center + horizon } },
      columns: (2.25cm, 3cm, 2.25cm, 2.75cm, 5cm),
      stroke: none,
      table.hline(stroke: 1.5pt),
      [], [*文字举例*], [*中文字体、字号要求*], [*英文及数字字体、字号要求*], [*其他格式要求*],
      table.hline(stroke: .75pt),
      [章标题], [第1章 引言], [黑体三号], [Arial三号], [居中书写，单倍行距，段前空24磅，段后空18磅],
      [一级节标题], [4.1 标题示例], [黑体四号], [Arial四号], [居左书写，行距为固定值20磅，段前空24磅，段后空6磅],
      [二级节标题], [3.2.2 标题示例], [黑体中四], [Arial中四], [居左书写，行距为固定值20磅，段前空12磅，段后空6磅],
      [三级节标题], [5.3.3.2 标题示例], [黑体小四], [Arial小四], [居左书写，行距为固定值20磅，段前空12磅，段后空6磅],
      table.hline(stroke: 1.5pt),
    ),
    caption: [字体、字型、字号及段落格式要求],
  ) <tbl-example>
]

@tbl-example 为字体、字型、字号及段落格式要求。

除此之外，#link("https://typst.app/universe", underline[typst 社区])也提供了 #link("https://typst.app/universe/package/tablem", underline[tablem]) 包和 #link("https://typst.app/universe/package/tblr", underline[tblr]) 包等资源，前者用于创建类似 markdown 写法的简化表格，后者实现了类似 LaTeX 的 #link("https://ctan.org/pkg/tabularray", underline[Tabularray]) 包的表生成及对齐辅助功能。

== 论文中表达式的示例

表达式主要是指数字表达式，例如数学表达式，也包括文字表达式。示例如下：

$
  "NH"^+_4 + 2"O"_2 -> "NO"^-_3 + "H"_2"O" + 2"H"^+
$ <eqt-example>

@eqt-example 为铵与氧气的反应，除手动编写外，社区还提供了 #link("https://typst.app/universe/package/typsium", underline[typsium]) 包和 #link("https://typst.app/universe/package/alchemist", underline[alchemist]) 包用于简化化学符号和方程式的书写。

对于化学结构式，社区提供了 #link("https://typst.app/universe/package/typed-smiles", underline[typed-smiles]) 包将 SMILES 字符串绘制为化学结构式，如下示例@typed-smiles-example 来自 typed-smiles：

#[
  #import "@preview/typed-smiles:0.10.0": smiles

  #figure(
    table(
      columns: (1fr, 1fr, 1fr, 1fr),
      align: center + horizon,
      stroke: 0.4pt + rgb("#d8d8d8"),

      [*Ethanol*], [*Alanine*], [*Chlorobenzene*], [*Furan*],
      [#smiles("CCO")], [#smiles("CC(N)C(=O)O")], [#smiles("ClC1=CC=CC=C1")], [#smiles("C1=CC=CO1")],
      [CCO], [CC(N)C(=O)O], [ClC1=CC=CC=C1], [C1=CC=CO1],
    ),
    caption: [化学结构式示例],
  ) <typed-smiles-example>
]

默认情况下，图表和行间公式都会自动编号，前者可通过设置 `numbering` 为 `none` 来避免编号，后者可通过添加单横杠（`-`）标签（`<->`）来标识该行间公式不需要编号：

$ y = integral_1^2 x^2 dif x $ <->

#align(center)[
  ```typ
  $ y = integral_1^2 x^2 dif x $ <->
  ```
]

此标签是不可引用的，如上等价于：

#align(center)[
  ```typ
  #math.equation(
    $ y = integral_1^2 x^2 dif x $,
    numbering: none,
    block: true
  )
  ```
]

后续数学公式仍然将正常编号。

$ F_n = floor(1 / sqrt(5) phi.alt^n) $

此外，也可以像 Markdown 一样编写行内公式：$x + y$。对于一些常用的写法，社区提供了 #link("https://typst.app/universe/package/quick-maths", underline[quick-maths])包和 #link("https://typst.app/universe/package/physica", underline[physica]) 包等资源来简化数学公式和物理公式的书写，还可以使用 #link("https://typst.app/universe/package/unify", underline[unify]) 包来简化单位的编写，如下示例来自 physica：

#[
  #import "@preview/physica:0.9.8": *

  $ curl(grad f), dd(x, y), pdv(, x, y, z, [2,k]) $

  #align(center)[
    ```typ
    $ curl(grad f), dd(x, y), pdv(, x, y, z, [2,k]) $
    ```
  ]
]

== 论文中代码块和算法的示例

*此部分在规范中未做要求。*Typst 中代码块默认支持语法高亮，如下@lst-example。

#figure(
  ```py
  def add(x, y):
    return x + y
  ```,
  caption: [Typst 原生代码块示例],
) <lst-example>

此外，社区也提供了 #link("https://typst.app/universe/package/codly", underline[codly]) 包和 #link("https://typst.app/universe/package/zebraw", underline[zebraw]) 包用于创建更美观易读的代码块，如下示例@zebraw-example 来自 zebraw：

#[
  #import "@preview/zebraw:0.6.3": *
  #show: zebraw

  #figure(
    ```typ
    #grid(
      columns: (1fr, 1fr),
      [Hello], [world!],
    )
    ```,
    caption: [zebraw 代码块示例],
  ) <zebraw-example>
]

对于算法和伪代码，社区提供了 #link("https://typst.app/universe/package/lovelace", underline[lovelace]) 包和 #link("https://typst.app/universe/package/algorithmic", underline[algorithmic]) 包等资源，如下示例@lovelace-example 和@algorithmic-example 分别来自 lovelace 和 algorithmic：

#[
  #import "@preview/lovelace:0.3.1": pseudocode-list

  #figure(
    kind: "algorithm",
    supplement: [算法],
    pseudocode-list[
      + do something
      + do something else
      + *while* still something to do
        + do even more
        + *if* not done yet *then*
          + wait a bit
          + resume working
        + *else*
          + go home
        + *end*
      + *end*
    ],
    caption: [lovelace 伪代码示例],
  ) <lovelace-example>
]

#[
  #import "@preview/algorithmic:1.0.7"
  #import algorithmic: algorithm, style-algorithm
  #show: style-algorithm

  #figure(
    kind: "algorithm",
    supplement: [算法],
    algorithm(vstroke: .5pt + luma(200), {
      import algorithmic: *
      Procedure("Binary-Search", ("A", "n", "v"), {
        Comment[Initialize the search range]
        Assign[$l$][$1$]
        Assign[$r$][$n$]
        LineBreak
        While($l <= r$, {
          Assign([mid], FnInline[floor][$(l + r) slash 2$])
          IfElseChain(
            $A ["mid"] < v$,
            { Assign[$l$][$"mid" + 1$] },
            [$A ["mid"] > v$],
            { Assign[$r$][$"mid" - 1$] },
            Return[mid],
          )
        })
        Return[*null*]
      })
    }),
    caption: [algorithmic 算法示例],
  ) <algorithmic-example>
]

模板默认为类型（`kind`）为（`"algorithm"`）的图表（`figure`）注册了计数器，可以在 `meta` 中修改此行为。与子图相同，使用时需要手动将图表（`figure`）的类型（`kind`）标记为`"algorithm"`。

== 其他

除上述列举的情形外，社区也提供了丰富的包资源用于简化或创建一些常见内容的编写，如几何图形、乐谱等等，详情请参考 #link("https://typst.app/universe/", underline[universe]) 自行探索。

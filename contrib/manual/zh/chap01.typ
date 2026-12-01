= 导　引

== 结构

*本模板提供的文档结构*可分为四个层次，其涵义如下：

- 文档前内容：封面、授权页等相对独立的内容
  - 中文封面（cover）
  - 英文封面（cover-en） ← 仅适用于研究生及以上
  - 书脊页（spine） ← 仅适用于研究生及以上
  - 指导小组与答辩委员会名单（committee） ← 仅适用于研究生及以上
  - 授权页（copyright）
- 前辅文（front-matter）：即正文前部分
  - 中文摘要（abstract） ← 前辅文从此页开始计数
  - 英文摘要（abstract-en）
  - 目录（outline-wrapper）
  - 插图目录（figure-list）
  - 表格目录（table-list）
  - 公式目录（equation-list）
  - 符号表（notation）
- 正文（main-matter） ← 正文重新计数
  - 正文内容
- 后辅文（back-matter）：即正文后部分
  - 参考文献（bilingual-bibliography）
  - 附录内容
  - 致谢页（acknowledge）
  - 声明页（declaration）
  - 简历/个人成果页（achievement）
  - 综合论文训练记录表（record-sheet） ← 仅适用于本科生
  - 指导教师学术评语（comments） ← 仅适用于硕士生及以上
  - 答辩委员会决议书（resolution） ← 仅适用于硕士生及以上

模板将自动根据 degree 调整内容和样式，如封面页、授权页、声明页等，即使在源码中引入了这些页面，这些页面也不会出现在最终的文档中。

依据上述的结构设计，本模板将文档拆分为了四个布局和多个页面，布局用于控制文档的整体样式和结构，页面用于控制具体页面的内容和样式。在所有配置前，模板会首先应用 `meta` 用于控制文档的元配置，其中包含了*基础的文本设置*（语言、区域和字体回滚开关）和*页面设置*（），同时也包含了 *PDF 的元信息*（标题、作者等）；封面页自身完全独立，模板会在封面页后应用全局样式布局 `doc`，用于控制封面页后所有内容的样式和结构，其中主要为*段落设置*（两端对齐、行距、段距等）和一些默认的*文本设置*等。`front-matter`、`main-matter` 和 `back-matter` 只涉及页面、标题与图表编号和相关的计数器配置。

`doc` 中定义了所有影响全局的样式，如段落设置、字体配置、引用样式等，如：

```typ
#show: it => doc(it, cite-style: "normal")
```

上述代码可将所有引用样式设置为正常的直立格式而非上标（super）格式。大部分布局和页面均提供了一定的内置选项用于个性化调整，您可以使用 #link("https://typst.app/docs/reference/foundations/function/#definitions-with", underline(`.with(...)`)) 覆盖函数的默认值。建议使用 Tinymist 进行编辑，Tinymist 会为编辑器提供相关的代码注释和类型提示，也可以直接在源码中查看相关的注释文档，以帮助您更好地使用和调整模板。

== 参考

*除了项目封面使用到的清华大学图形素材外，本模板基于 MIT 协议开源*，您可以在 GitHub 上找到本模板的源代码和使用说明，项目地址为 #link("https://github.com/tuna/thuthesis-typst/")，欢迎提供反馈和建议。

typst 语法可以参考 #link("https://typst.app/docs/", underline[Typst 官方文档]) 和 #link("https://typst-doc-cn.github.io/docs/", underline[Typst 中国社区的翻译])，常见问题可以参考 #link("https://typst.dev/guide/", underline[Typst 中文社区导航])，进阶学习可以参考 #link("https://typst.dev/tutorial/", underline[小蓝书])。

此外，对于一些常用的工具，您可以查找 #link("https://typst.app/universe/", underline[universe]) 中的包进一步了解，本模板旨在提供基础的开箱即用的功能，您可以在此基础上进行扩展和修改。

#line(length: 100%)

#align(center)[*以下部分为完整的示例，参考了本科生综合论文训练模板和 ThuThesis 提供的内容，包含了大部分的功能和用法。*]

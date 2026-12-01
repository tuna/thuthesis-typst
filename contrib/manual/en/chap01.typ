= Guide

== Structure

*The document structure provided by this template* can be divided into four levels, as follows:

- Before-document content: relatively independent content such as the cover and the copyright page
  - Chinese cover (cover)
  - English cover (cover-en) ← only for graduate students and above
  - Spine page (spine) ← only for graduate students and above
  - Supervisory group and defense committee list (committee) ← only for graduate students and above
  - Copyright page (copyright)
- Front matter: the part before the main text
  - Chinese abstract (abstract) ← front matter starts counting from this page
  - English abstract (abstract-en)
  - Table of contents (outline-wrapper)
  - List of figures (figure-list)
  - List of tables (table-list)
  - List of equations (equation-list)
  - Notation (notation)
- Main matter ← the main text starts counting anew
  - Main content
- Back matter: the part after the main text
  - Bibliography (bilingual-bibliography)
  - Appendix content
  - Acknowledgements (acknowledge)
  - Declaration (declaration)
  - Resume / achievements (achievement)
  - Comprehensive thesis training record sheet (record-sheet) ← only for undergraduates
  - Advisor's academic comments (comments) ← only for master's students and above
  - Defense committee resolution (resolution) ← only for master's students and above

The template automatically adjusts content and styles according to `degree`, such as the cover, copyright, and declaration pages; even if these pages are included in the source, they will not appear in the final document when they do not apply.

Based on the structure above, the template splits the document into four layouts and multiple pages. Layouts control the overall style and structure, while pages control the content and style of specific pages. Before any configuration, the template first applies `meta` to control the document's metadata configuration, which includes *basic text settings* (language, region, and font fallback switches) and *page settings* (), as well as *PDF metadata* (title, author, etc.). The cover page is completely independent; after the cover, the template applies the global `doc` layout, which controls the style and structure of all content after the cover, mainly *paragraph settings* (justification, line spacing, paragraph spacing, etc.) and some default *text settings*. `front-matter`, `main-matter`, and `back-matter` only concern pages, heading and figure numbering, and the related counters.

`doc` defines all global styles, such as paragraph settings, font configuration, and citation style, for example:

```typ
#show: it => doc(it, cite-style: "normal")
```

The code above sets all citation styles to upright (normal) instead of superscript (super). Most layouts and pages provide built-in options for customization; you can override function defaults with #link("https://typst.app/docs/reference/foundations/function/#definitions-with", underline(`.with(...)`)). It is recommended to use Tinymist for editing; Tinymist provides code comments and type hints, and you can also read the related documentation comments directly in the source to better use and adjust the template.

== References

*Except for the Tsinghua University graphic assets used on the project cover, this template is open-sourced under the MIT license*. You can find the source code and usage instructions on GitHub at #link("https://github.com/tuna/thuthesis-typst/"); feedback and suggestions are welcome.

For Typst syntax, see #link("https://typst.app/docs/", underline[the official Typst documentation]) and #link("https://typst-doc-cn.github.io/docs/", underline[the Chinese community translation]). For common questions, see #link("https://typst.dev/guide/", underline[the Typst Chinese community guide]). For advanced learning, see #link("https://typst.dev/tutorial/", underline[the Little Blue Book]).

In addition, you can explore packages for commonly used tools in #link("https://typst.app/universe/", underline[universe]). This template aims to provide basic out-of-the-box functionality that you can extend and modify.

#line(length: 100%)

#align(center)[*The following is a complete example, based on the undergraduate comprehensive thesis training template and the content provided by ThuThesis, covering most features and usage.*]

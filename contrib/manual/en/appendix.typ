#import "/src/utils/font.typ": use-size

// Appendix
// For undergraduates: please adjust this part according to your department's specific requirements.
// The example content is wrapped in `if false` so that syntax highlighting and structural hints remain available in the editor.
// To enable this content, change it to `if true` or remove the `if` condition wrapper.
#if false [
  = Survey Report on Foreign-Language Materials (or Written Translation)

  #align(center)[Title of the survey report (or written translation)]

  Write a survey report or translate 1-2 articles covering at least 5,000 printed characters of foreign-language text (no less than 20,000 printed characters of foreign-language text).

  == #lorem(3)

  === #lorem(3)

  Appendix content; images can also be included here, such as @appendix-img. By default, figures and tables in an appendix are not added to the corresponding lists. Figures referenced earlier can also be displayed normally@fig-example.

  #figure(image("../fig/example-image-a.pdf", width: 50%), caption: [Image test]) <appendix-img>

  #v(22pt)

  #align(center)[References (or the original index corresponding to the written translation)]

  #{
    set text(size: use-size("五号"))

    set enum(
      body-indent: 20pt,
      numbering: "[1]",
      indent: 0pt,
    )

    [
      + XXX. Proceedings of the International Symposium on Information Technology and Information Services: Volume A [C]. Beijing: China Social Sciences Press, 1994.
    ]
  }
]

= Other Content

An appendix supplements the main body and is not mandatory.

Content that is not suitable for the main text but is valuable for reference, such as formula derivations, algorithm programs, drawings, and data tables. Delete this chapter if there is no such content.

The following content may be included in an appendix after the main text:

— Material that is needed for the completeness of the thesis but would impair the organization and logic of the main text if included there, including more detailed information, deeper descriptions of research methods and techniques, and supplementary information useful for understanding the main text.

— Material that is too long or based on reproductions to be conveniently included in the main text.

— Rare and valuable materials that are not convenient to include in the main text.

— Materials that are not necessary for general readers but are valuable to peers in the field.

— Literature that is not cited in the main text but has been read or contains supplementary information.

— Important raw data, mathematical derivations, structural diagrams, statistical tables, computer printouts, etc.

#figure(
  kind: grid,
  supplement: [Figure],
  caption: [Example of a group figure in an appendix; figures in appendices are not included in the lists by default],
  grid(
    columns: (1fr,) * 2,
    figure(block("This is subfigure example 1 in an appendix", stroke: red + 1pt, inset: 1em), caption: [This is subfigure example 1 in an appendix]),
    figure(block("This is subfigure example 2 in an appendix", stroke: red + 1pt, inset: 1em), caption: [This is subfigure example 2 in an appendix]),
  ),
)

$
  1 + 1 = 2
$ <->

$
  e^(i pi) + 1 = 0
$

#v(2em)

#align(center)[References]

#{
  set text(size: use-size("五号"))
  set enum(body-indent: 20pt, numbering: "[1]", indent: 0pt)

  [
    + XXX. Proceedings of the International Symposium on Information Technology and Information Services: Volume A [C]. Beijing: China Social Sciences Press, 1994.
  ]
}

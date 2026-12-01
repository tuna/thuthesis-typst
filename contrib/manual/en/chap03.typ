#import "/src/utils/font.typ": use-size

= Examples of Figures, Tables, and Expressions

When referencing figures and tables, you can directly use `<lab>` and `@ref`, such as @fig-example, @tbl-example, and @eqt-example.

// If you prefer the LaTeX/i-figured citation style, i.e., using prefixes such as `@fig:`, `@tbl:`, `@eqt:`, `@lst:`, and `@alg:` to categorize references, you can enable `use-latexref` in `meta` and then also use forms such as @fig:fig-example, @tbl:tbl-example, @eqt:eqt-example, @lst:lst-example, and @alg:example-pseudocode.

== Examples of figures in a thesis

A figure should be self-explanatory: one can understand its meaning by looking only at the figure, its title, and its legend, without reading the text. An example follows:

#figure(
  image("../fig/example-image-a.pdf", width: 9.74cm),
  caption: [Ultraviolet–visible absorption spectra of purple bacteria samples measured after 30 minutes of irradiation with different light sources; this demonstrates hanging alignment in a multi-line list of figures, and again demonstrates hanging alignment in a multi-line list of figures],
) <fig-example>

@fig-example shows the ultraviolet–visible absorption spectra of purple bacteria samples measured after 30 minutes of irradiation with different light sources#footnote[Figure caption requirements: place the caption below the figure, indented by two spaces; use the small five (小五) font size, with Chinese in Songti and Western text in Times New Roman.].

Set the `kind` of a `figure` to `grid` to mark it as a group figure. Group figures apply only to multiple images (i.e., figures whose kind is `image`); *if other kinds are involved in the group, they will not be treated as subfigures*. Subfigures can be referenced normally: @subfig-a and @subfig-b.

#figure(
  grid(columns: (1fr,) * 3, align: horizon)[
    #figure(
      image("../fig/example-image-a.pdf", width: 80%),
      // Setting only `outlined` to false updates the subfigure number but no longer
      // shows it in the outline; setting `numbering` to none further prevents the
      // figure number from being updated.
      numbering: none,
      outlined: false,
      caption: [This figure is not included in the list of figures],
    )
  ][
    #figure(
      block("This is subfigure example 1", stroke: red + 1pt, inset: 1em),
      caption: [This is subfigure example 1],
    ) <subfig-a>
  ][
    #figure(
      block("This is subfigure example 2", stroke: red + 1pt, inset: 1em),
      caption: [This is subfigure example 2],
    ) <subfig-b>
  ],
  caption: [Example of subfigure arrangement],
  kind: grid, // Set kind to grid to mark this as a group figure
  supplement: [Figure],
) <fig-subexample>

== Examples of tables in a thesis

A table should be self-explanatory. Normally, the content and test items of a table are read horizontally from left to right, and the data are read vertically in order. An example follows:

#[
  #set text(size: use-size("五号"))

  #figure(
    table(
      align: (x, y) => { if x == 4 and y >= 1 { left + horizon } else { center + horizon } },
      columns: (2.25cm, 3cm, 2.25cm, 2.75cm, 5cm),
      stroke: none,
      table.hline(stroke: 1.5pt),
      [], [*Text example*], [*Chinese font and size requirements*], [*English and numeric font and size requirements*], [*Other formatting requirements*],
      table.hline(stroke: .75pt),
      [Chapter title], [Chapter 1 Introduction], [Heiti, size 3], [Arial, size 3], [Centered, single line spacing, 24 pt before, 18 pt after],
      [Level-1 heading], [4.1 Example heading], [Heiti, size 4], [Arial, size 4], [Left-aligned, fixed line spacing 20 pt, 24 pt before, 6 pt after],
      [Level-2 heading], [3.2.2 Example heading], [Heiti, medium 4], [Arial, medium 4], [Left-aligned, fixed line spacing 20 pt, 12 pt before, 6 pt after],
      [Level-3 heading], [5.3.3.2 Example heading], [Heiti, small 4], [Arial, small 4], [Left-aligned, fixed line spacing 20 pt, 12 pt before, 6 pt after],
      table.hline(stroke: 1.5pt),
    ),
    caption: [Font, typeface, size, and paragraph formatting requirements],
  ) <tbl-example>
]

@tbl-example gives the font, typeface, size, and paragraph formatting requirements.

In addition, the #link("https://typst.app/universe", underline[Typst community]) provides packages such as #link("https://typst.app/universe/package/tablem", underline[tablem]), which creates simplified tables with a Markdown-like syntax, and #link("https://typst.app/universe/package/tblr", underline[tblr]), which implements table generation and alignment helpers similar to LaTeX's #link("https://ctan.org/pkg/tabularray", underline[Tabularray]) package.

== Examples of expressions in a thesis

Expressions mainly refer to numeric expressions, such as mathematical expressions, but also include textual expressions. An example follows:

$
  "NH"^+_4 + 2"O"_2 -> "NO"^-_3 + "H"_2"O" + 2"H"^+
$ <eqt-example>

@eqt-example shows the reaction between ammonium and oxygen. Besides writing them manually, the community also provides the #link("https://typst.app/universe/package/typsium", underline[typsium]) and #link("https://typst.app/universe/package/alchemist", underline[alchemist]) packages to simplify chemical symbols and equations.

For chemical structure formulas, the community provides the #link("https://typst.app/universe/package/typed-smiles", underline[typed-smiles]) package, which draws SMILES strings as chemical structure formulas. The following example@typed-smiles-example comes from typed-smiles:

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
    caption: [Example chemical structure formulas],
  ) <typed-smiles-example>
]

By default, figures, tables, and display equations are numbered automatically. The former can avoid numbering by setting `numbering` to `none`, and the latter can be marked as unnumbered by adding a single-hyphen (`-`) label (`<->`):

$ y = integral_1^2 x^2 dif x $ <->

#align(center)[
  ```typ
  $ y = integral_1^2 x^2 dif x $ <->
  ```
]

This label cannot be referenced; the code above is equivalent to:

#align(center)[
  ```typ
  #math.equation(
    $ y = integral_1^2 x^2 dif x $,
    numbering: none,
    block: true
  )
  ```
]

Subsequent mathematical formulas are still numbered normally.

$ F_n = floor(1 / sqrt(5) phi.alt^n) $

In addition, inline formulas can be written as in Markdown: $x + y$. For some common notations, the community provides packages such as #link("https://typst.app/universe/package/quick-maths", underline[quick-maths]) and #link("https://typst.app/universe/package/physica", underline[physica]) to simplify mathematical and physics formulas, and the #link("https://typst.app/universe/package/unify", underline[unify]) package to simplify unit notation. The following example comes from physica:

#[
  #import "@preview/physica:0.9.8": *

  $ curl(grad f), dd(x, y), pdv(, x, y, z, [2,k]) $

  #align(center)[
    ```typ
    $ curl(grad f), dd(x, y), pdv(, x, y, z, [2,k]) $
    ```
  ]
]

== Examples of code blocks and algorithms in a thesis

*This part is not required by the regulations.* Typst supports syntax highlighting in code blocks by default, as shown in @lst-example.

#figure(
  ```py
  def add(x, y):
    return x + y
  ```,
  caption: [Example of a native Typst code block],
) <lst-example>

In addition, the community provides the #link("https://typst.app/universe/package/codly", underline[codly]) and #link("https://typst.app/universe/package/zebraw", underline[zebraw]) packages to create more beautiful and readable code blocks. The following example@zebraw-example comes from zebraw:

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
    caption: [Example of a zebraw code block],
  ) <zebraw-example>
]

For algorithms and pseudocode, the community provides packages such as #link("https://typst.app/universe/package/lovelace", underline[lovelace]) and #link("https://typst.app/universe/package/algorithmic", underline[algorithmic]). The following examples @lovelace-example and @algorithmic-example come from lovelace and algorithmic, respectively:

#[
  #import "@preview/lovelace:0.3.1": pseudocode-list

  #figure(
    kind: "algorithm",
    supplement: [Algorithm],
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
    caption: [Example of lovelace pseudocode],
  ) <lovelace-example>
]

#[
  #import "@preview/algorithmic:1.0.7"
  #import algorithmic: algorithm, style-algorithm
  #show: style-algorithm

  #figure(
    kind: "algorithm",
    supplement: [Algorithm],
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
    caption: [Example of an algorithmic algorithm],
  ) <algorithmic-example>
]

The template registers a counter by default for figures with kind `"algorithm"`; this behavior can be changed in `meta`. As with subfigures, you need to manually mark the figure's kind as `"algorithm"` when using it.

== Other

In addition to the cases listed above, the community provides a wealth of packages for simplifying or creating common content, such as geometric figures and musical scores. Please refer to #link("https://typst.app/universe/", underline[universe]) to explore them yourself.

#let _placed-top(dy, content) = place(center + top, content, dy: dy)
#let _placed-bottom(dy, content) = place(center + bottom, content, dy: dy)

/// Stretch text to the given width when it is narrower than `width`.
#let _stretch-text(str, width) = {
  let n = str.clusters().len()
  if n <= 1 { str } else {
    let tracking = (width - n * 1em) / (n - 1)
    if tracking > 0em { text(tracking: tracking, str) } else { str }
  }
}

/// Cover Page
///
/// - anonymous (bool): Whether to use anonymous mode.
/// - fonts (dictionary): The font family to use.
/// - info (dictionary): The information to be displayed on the cover page. Postdoc reports additionally use `clc`, `udc`, `id`, `secret-level`, `discipline-level-1`, `discipline-level-2`, `start-date`, `end-date`, and `title-en`.
/// - degree (str): The degree.
/// - degree-type (str): The type of degree.
/// - twoside (bool, str): Whether to use two-sided printing.
/// - doc-info (dictionary): The document information to extend the info with.
/// - content (list): Custom content to be used instead of the preset content.
/// - info-items (dictionary): The items to be displayed in the info section, mapping keys to their display names.
/// - info-item-width (length, auto, none): The width of the info item labels. If `auto`, a default width is used based on the degree type.
/// -> content
#let cover(
  // from entry
  anonymous: false,
  fonts: (:),
  info: (:),
  degree: "bachelor",
  degree-type: "academic",
  twoside: false, // only for postdoc
  // options
  doc-info: (:),
  content: [],
  info-items: (:),
  info-item-width: none,
) = {
  import "../utils/font.typ": _use-cjk-fonts, _use-fonts, use-size
  import "../utils/util.typ": is-not-empty

  let fixed-text(str, width) = text(tracking: (width - str.clusters().len() * 1em) / (str.clusters().len() - 1), str)

  info = doc-info + info

  let use-fonts = name => _use-fonts(fonts, name)
  let use-cjk-fonts = name => _use-cjk-fonts(fonts, name)
  let use-anonymous = width => block(width: width, fill: black, "", outset: (y: 2pt))

  let has-co-supervisor = info.at("co-supervisor", default: none) not in (none, ())

  // @typstyle off
  let postdoc-info-items = (
    clc: "分类号", secret: "密级",
    udc: "U D C", id: "编号",
    author: "博士后姓名",
    discipline-1: "流动站（一级学科）名称",
    discipline-2: "专　业（二级学科）名称",
  )

  info-items = (
    (department: "系别", major: "专业", author: "姓名", supervisor: "指导教师")
      + if has-co-supervisor { (co-supervisor: "联合指导教师") } else { (:) }
      + if degree == "postdoc" { postdoc-info-items } else { (:) }
      + info-items
  )

  assert(
    info-items.keys().all(k => k in info),
    message: "Required info-items for info: " + info-items.keys().filter(k => k not in info).join(", "),
  )

  // Calculate suitable width of info items
  info-item-width = if info-item-width == none {
    if has-co-supervisor { 5em } else { 4em }
  } else if info-item-width == auto {
    calc.max(info-items.values().map(v => v.clusters().len())) * 1em
  } else { info-item-width }

  let format-info-item(it) = block(
    width: info-item-width + if degree == "bachelor" { 0em } else { 0.5em },
    fixed-text(it, info-item-width) + if degree == "bachelor" { "" } else { " " },
  )

  info.supervisor = info.supervisor.chunks(2)
  if has-co-supervisor { info.co-supervisor = info.co-supervisor.chunks(2) }

  // Calculate suitable width of supervisor
  let supervisor-width = {
    let name-width = calc.max(
      info.author.clusters().len(),
      ..info.supervisor.map(p => p.first().clusters().len()),
      ..if has-co-supervisor { info.co-supervisor.map(p => p.first().clusters().len()) },
    )
    let post-width = calc.max(
      ..info.supervisor.map(p => p.last().clusters().len()),
      ..if has-co-supervisor { info.co-supervisor.map(p => p.last().clusters().len()) },
    )

    if name-width <= 2 and info.supervisor.all(p => p.first().clusters().len() < p.last().clusters().len()) {
      (3em, calc.max(4, post-width) * 1em)
    } else { (calc.max(4, name-width) * 1em, calc.max(3, post-width) * 1em) }
  }

  info.author = if anonymous { use-anonymous(4em) } else {
    block(fixed-text(info.author, supervisor-width.first()), width: supervisor-width.first())
  }

  let format-supervisor(arr) = arr
    .intersperse("")
    .map(p => if p == "" { ("", "") } else if anonymous { use-anonymous(8em) } else {
      block(
        fixed-text(p.first(), supervisor-width.first()) + "　" + fixed-text(p.last(), supervisor-width.last()),
        width: supervisor-width.sum() + 1em,
      )
    })
  info.supervisor = format-supervisor(info.supervisor)

  if has-co-supervisor { info.co-supervisor = format-supervisor(info.co-supervisor) }

  let format-info(items) = grid(
    align: (center + horizon, center + horizon, left), columns: (2.80cm, 0.82cm, 5.62cm), row-gutter: 0.715cm,
    ..items.keys().map(k => (format-info-item(items.at(k)), "：", info.at(k))).flatten()
  )

  let display-zh(date) = {
    let date-list = ("○", "一", "二", "三", "四", "五", "六", "七", "八", "九", "十", "十一", "十二")
    str(date.year()).clusters().map(c => date-list.at(int(c))).sum() + "年" + date-list.at(date.month()) + "月"
  }

  // Render the bachelor cover page.
  let _cover-bachelor = () => {
    set page(margin: (top: 3.8cm, bottom: 3.2cm, x: 3cm))
    v(34pt)
    stack(dir: ltr, h(5pt), image("../assets/thu-fig-logo.pdf", width: 49pt), h(10pt), align(
      image("../assets/thu-text-logo.pdf", width: 112pt, height: 41pt, fit: "stretch"),
      horizon,
    ))
    text(size: use-size("小初"), font: use-fonts("HeiTi"), weight: "bold", "综合论文训练", tracking: 0.3em)
    v(1.4em)
    set par(leading: 0.95em)
    text(size: use-size("一号"), font: use-fonts("HeiTi"), info.title.join("\n"))
    set par(leading: 0.6em)
    _placed-bottom(-16.8em, text(size: use-size("三号"), font: use-cjk-fonts("FangSong"), format-info(info-items)))
    _placed-bottom(-5em, text(size: use-size("三号"), font: use-cjk-fonts("SongTi"), display-zh(info.date)))
  }

  // Render the postdoctoral cover and title pages.
  let _cover-postdoc = () => {
    let _underlined(width, body) = box(width: width, inset: (bottom: .3em), stroke: (bottom: .7pt), align(center, body))
    let to-content = value => if type(value) == array { value.join("\n") } else { value }
    let line-leading = (size, factor) => factor * use-size(size)

    set page(margin: 3cm)
    set text(font: use-fonts("SongTi"), size: use-size("小四"))

    let report-date = info.date
    let start-date = info.at("start-date", default: info.date)
    let end-date = info.at("end-date", default: info.date)
    let title = to-content(info.title)
    let title-en = to-content(info.at("title-en", default: []))

    let meta-row(key, value, cjk: true) = {
      let label = postdoc-info-items.at(key)
      if cjk { _stretch-text(label, 3.1em) } else { box(width: 3.1em, align(left, label)) }
      h(1pt)
      _underlined(3.7cm, value)
    }
    let info-row(label, value) = (
      block(width: 11em, height: 2.6em, align(left + horizon, label)),
      block(width: 1em, height: 2.6em, align(center + horizon, [])),
      block(height: 2.6em, align(left + horizon, value)),
    )

    // 博士后研究报告封面
    v(0.35cm)
    text(size: use-size("四号"), {
      set par(leading: line-leading("四号", 2.6))
      grid(
        columns: (1fr, 1fr),
        align: (left, right),
        meta-row("clc", info.at("clc")),
        [#postdoc-info-items.at("secret")#h(1pt)#_underlined(3.7cm, info.at("secret"))],

        meta-row("udc", info.at("udc"), cjk: false),
        [#postdoc-info-items.at("id")#h(1pt)#_underlined(3.7cm, info.at("id"))],
      )
    })

    v(3.15cm)
    set par(leading: line-leading("小二", 2.6))
    text(size: use-size("小二"), font: use-fonts("HeiTi"), weight: "bold", tracking: 1.5em, "清华大学")
    linebreak()
    text(size: use-size("小二"), font: use-fonts("HeiTi"), weight: "bold", tracking: 0.5em, "博士后研究工作报告")

    v(0.2cm)
    block(width: 100%, height: 4cm, align(center + horizon, {
      set par(leading: line-leading("四号", 3.46))
      text(size: use-size("四号"), underline(offset: 1em, stroke: .7pt, title))
    }))

    v(0.4cm)
    text(size: use-size("小四"), info.author)

    v(1.4cm)
    set par(leading: line-leading("小四", 1.58))
    [工作完成日期#h(1em)#_underlined(5.9cm, start-date.display("[year]年[month padding:none]月") + "—" + end-date.display("[year]年[month padding:none]月"))]
    linebreak()
    [报告提交日期#h(1em)#_underlined(5.9cm, report-date.display("[year]年[month padding:none]月"))]

    v(0.45cm)
    set par(leading: line-leading("小四", 2))
    [清华大学人事处（北京）]
    linebreak()
    report-date.display("[year]年[month padding:none]月")

    // 博士后研究报告题名页
    if twoside in (true, "true") { pagebreak(to: "odd") } else { pagebreak() }
    set page(margin: 3cm)
    set par(leading: line-leading("小四", 2.6))
    v(1.5cm)

    block(width: 100%, height: 3cm, align(center + horizon, {
      set par(leading: line-leading("三号", 1.95))
      text(size: use-size("三号"), title)
    }))
    v(0.15cm)
    block(width: 100%, height: 3cm, align(center + horizon, {
      set par(leading: line-leading("四号", 1.36))
      text(size: use-size("四号"), title-en)
    }))

    v(0.4cm)
    grid(
      columns: (11em, 1em, 1fr),
      row-gutter: 0pt,
      ..info-row(_stretch-text(postdoc-info-items.at("author"), 11em), info.author),
      ..info-row(_stretch-text(postdoc-info-items.at("discipline-1"), 11em), info.at("discipline-1")),
      ..info-row(_stretch-text(postdoc-info-items.at("discipline-2"), 11em), info.at("discipline-2")),
    )

    v(2.7cm)
    [研究工作起始时间#h(1em)#start-date.display("[year]年[month padding:none]月[day padding:none]日")]
    linebreak()
    [研究工作期满时间#h(1em)#end-date.display("[year]年[month padding:none]月[day padding:none]日")]

    v(2.1cm)
    [清华大学人事处（北京）]

    v(0.6cm)
    set par(leading: line-leading("五号", 1.3))
    text(size: use-size("五号"), report-date.display("[year]年[month padding:none]月"))
  }

  // Render the master and doctor cover page.
  let _cover-graduate = () => {
    set page(margin: (x: 4cm, y: 6cm))
    set par(leading: 1.15em, spacing: 1.32em)
    v(1.2em)
    text(size: use-size("一号"), font: use-fonts("HeiTi"), info.title.join("\n"))
    parbreak()
    text(size: use-size("小二"), font: use-fonts("SongTi"), [（申请清华大学#info.degree-name;学位论文）])
    set par(leading: 0.6em)
    _placed-top(25.8em, text(size: use-size("三号"), font: use-cjk-fonts("FangSong"), format-info(info-items)))
    _placed-bottom(-0.9em, text(size: use-size("三号"), font: use-cjk-fonts("SongTi"), display-zh(info.date)))
  }

  // Render cover page
  set align(center)
  if is-not-empty(content) { content } else {
    (bachelor: _cover-bachelor, postdoc: _cover-postdoc).at(degree, default: _cover-graduate)()
  }
}

/// English Cover Page
///
/// - anonymous (bool): Whether to use anonymous mode.
/// - fonts (dictionary): The font family to use.
/// - info (dictionary): The information to be displayed on the cover page.
/// - degree (str): The degree.
/// - degree-type (str): The type of degree.
/// - twoside (bool, str): Whether to use two-sided printing.
/// - info-items (dictionary): The items to be displayed in the info section, mapping keys to their display names.
/// -> content
#let cover-en(
  // from entry
  anonymous: false,
  fonts: (:),
  info: (:),
  degree: "master",
  degree-type: "academic",
  twoside: false,
  // options
  info-items: (supervisor: "Thesis Supervisor", co-supervisor: "Associate Supervisor"),
) = {
  if degree in ("bachelor", "postdoc") { return }

  import "../utils/util.typ": twoside-pagebreak
  import "../utils/font.typ": _use-fonts, use-size

  let date = context info.at("date", default: document.date).display("[month repr:long], [year]")

  let use-fonts = name => _use-fonts(fonts, name)
  let use-anonymous = width => block(width: width, fill: black, "", outset: (y: 2pt))

  let format-supervisor(items) = grid(
    align: (right, left), columns: (5.95cm, 1fr), rows: 1.1cm, column-gutter: 9.5pt,
    ..items
      .pairs()
      .filter(((k, _)) => info.at(k, default: ()) != ())
      .map(((k, v)) => (v + " : ", if anonymous { use-anonymous(10em) } else { info.at(k).intersperse("") }))
      .flatten()
  )

  if type(info.title) == str { info.title = info.title.split("\n") }

  /// Render cover page
  twoside-pagebreak(twoside)

  set align(center)
  set page(margin: (x: 4cm, y: 5.8cm))
  set text(size: use-size("三号"))

  text(size: use-size("二号"), font: use-fonts("HeiTi"), strong(info.title.join("\n")))

  _placed-bottom(-11.64em, {
    set par(leading: 1em, spacing: 1.05em)
    set text(font: use-fonts("SongTi"))
    [
      Thesis submitted to

      *Tsinghua University*

      in partial fulfillment of the requirement

      for the degree of
    ]
    v(-0.4pt)
    strong(text(font: use-fonts("HeiTi"), info.degree-name))
    v(3pt)
    [in]
    v(3pt)
    strong(text(font: use-fonts("HeiTi"), info.major))
  })

  _placed-bottom(-2.56em, {
    set text(font: use-fonts("HeiTi"))
    [by]
    v(3pt)
    strong(if anonymous { use-anonymous(5em) } else { info.author })
    v(-21pt)
    text(font: use-fonts("SongTi"), tracking: -0.45pt, format-supervisor(info-items))
  })

  _placed-bottom(3pt, strong(text(font: use-fonts("HeiTi"), date)))
}

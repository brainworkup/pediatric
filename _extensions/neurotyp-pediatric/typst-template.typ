// brainworkup letterhead
#let bwu = (
  navy: rgb("#1B365D"),
  teal: rgb("#2A9D8F"),
  charcoal: rgb("#2D2D2D"),
)

#let letterhead(
  variant: "wordmark", // "wordmark" | "stacked" | "monogram"
  name: "Joey W. Trampush, Ph.D.",
  title: "Chief Neuropsychologist",
  line1: "Neuropsychological Assessment",
  line2: "Across the Lifespan",
  accent: bwu.navy,
  serif: "Equity B",
  sans: "Source Sans 3",
  // Echo the accent as a hairline rule (+ thick chip-segment) under the letterhead.
  rule: true,
) = {
  let ink = bwu.charcoal
  let word(size) = text(font: serif, size: size, fill: ink, tracking: -0.01em)[brain#text(fill: accent)[workup]]

  let mark = if variant == "stacked" {
    text(font: serif, size: 40pt, fill: ink, tracking: -0.01em)[
      #set par(leading: 0.18em)
      brain \ #text(fill: accent)[workup]
    ]
  } else if variant == "monogram" {
    grid(
      columns: 2,
      column-gutter: 11pt,
      align: horizon,
      // 2pt down-nudge: pure horizon centering leaves the chip floating a
      // hair above the wordmark's optical center.
      move(dy: 2pt, box(
        fill: accent,
        inset: (x: 6pt, y: 6pt),
        radius: 1.5pt,
        text(font: sans, weight: "bold", size: 21pt, fill: white,
          top-edge: "ascender", bottom-edge: "baseline")[bwu],
      )),
      word(30pt),
    )
  } else {
    word(38pt)
  }

  let contact = {
    set align(right)
    block(below: 1.1em, {
      set par(leading: 0.45em)
      text(font: sans, weight: "bold", size: 9.5pt, fill: accent, tracking: 0.04em)[
        #upper(line1) \ #upper(line2)
      ]
    })
    block({
      set par(leading: 0.45em)
      text(font: serif, size: 10.5pt, fill: ink)[
        #text(weight: "bold", name) \ #text(style: "italic", size: 10pt, title)
      ]
    })
  }

  block(
    width: 100%,
    below: 18pt,
    {
      grid(
        columns: (1fr, auto),
        align: (left + bottom, right + bottom),
        mark, contact,
      )
      if rule {
        // Navy echo of the monogram chip: hairline rule with a short thick
        // segment at the left edge.
        v(9pt)
        box(width: 100%, height: 0pt, {
          line(length: 100%, stroke: 0.7pt + accent)
          place(left + horizon, line(length: 30pt, stroke: 2.4pt + accent))
        })
      }
    },
  )
}


#let report(
  title: "NEUROCOGNITIVE EXAMINATION",
  author: "Joey W. Trampush, Ph.D.",
  patient: [],
  name: [],
  doe: [],
  date_of_report: [],
  date: none,
  lang: "en",
  region: "US",
  paper: "us-letter",
  margin: (top: 30mm, right: 25mm, bottom: 30.25mm, left: 25mm),
  font: "Equity B",
  body-font: "Equity B",
  fontsize: 11.5pt,
  title-size: 1.5em,
  heading-family: "Source Sans 3",
  heading-weight: "bold",
  heading-style: "normal",
  heading-color: black,
  heading-line-height: 0.65em,
  sectionnumbering: none,
  toc: false,
  cols: 1,
  letterhead-variant: "monogram",
  letterhead-accent: rgb("#1B365D"),
  letterhead-name: "Joey W. Trampush, Ph.D.",
  letterhead-title: "Chief Neuropsychologist",
  doc,
) = {
  // Metadata
  set document(title: title, author: author)

  // Set page size, margins, and header.
  // Set up page properties
  set page(
    paper: paper,
    margin: margin,
    header: none,
    numbering: "1/1",
    number-align: center,
    columns: cols,
  )

  // Keep the running header on the same left/right edges as the body.
  set page(header-ascent: 12pt, header: context {
    if counter(page).get().first() > 1 {
      set text(font: body-font, size: 9pt)
      set par(justify: false, leading: 0pt)
      grid(
        columns: (1fr, auto, 1fr),
        column-gutter: 12pt,
        align: (left, center, right),
        strong[CONFIDENTIAL], name, doe,
      )
    }
  })

  set text(font: body-font, size: fontsize, lang: lang, region: region)
  set par(justify: true, leading: 0.65em, spacing: 0.85em)
  show math.equation: set text(weight: 400)

  // Explicit heading blocks override inherited Quarto paragraph spacing.
  set heading(numbering: sectionnumbering)
  show heading: it => {
    let heading-size = if it.level == 1 { 14pt } else if it.level == 2 { 12pt } else { 11.5pt }
    block(
      width: 100%,
      above: if it.level == 1 { 18pt } else { 12pt },
      below: 6pt,
      breakable: false,
      sticky: true,
    )[
      #set align(left)
      #set par(justify: false, leading: heading-line-height)
      #text(
        font: heading-family,
        size: heading-size,
        weight: heading-weight,
        style: heading-style,
        fill: heading-color,
        it.body,
      )
    ]
  }

  // Links
  show link: set text(font: font, fill: rgb(154, 37, 60), weight: 450)
  show link: underline

  // Letterhead (first page only — it sits at the top of the body)
  letterhead(
    variant: letterhead-variant,
    name: letterhead-name,
    title: letterhead-title,
    accent: letterhead-accent,
    serif: font,
    sans: heading-family,
  )

  // Reserve a full block so the report title cannot overlap the first heading.
  block(width: 100%, above: 0pt, below: 18pt, breakable: false, sticky: true)[
    #set align(center)
    #set par(justify: false, leading: 0.5em)
    #text(font: font, weight: 600, size: title-size, title)
  ]

  if date != none {
    align(center)[#block(inset: 1em)[
      #date
    ]]
  }

  if cols == 1 {
    doc
  } else {
    columns(cols, doc)
  }
}

#set table(
  inset: 6pt,
  stroke: none,
)

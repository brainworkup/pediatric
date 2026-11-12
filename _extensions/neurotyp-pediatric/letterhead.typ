// brainworkup letterhead
// Paste above `#let report(` in typst-template.typ, or keep as a file and
// `#import "letterhead.typ": letterhead` from a Typst document.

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
    below: 2.4em,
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

// Preview: `typst compile letterhead.typ`
#set page(paper: "us-letter", margin: (top: 30mm, x: 25mm, bottom: 30mm))
#letterhead()
#v(3em)
#letterhead(variant: "stacked")
#v(3em)
#letterhead(variant: "monogram", accent: bwu.teal)

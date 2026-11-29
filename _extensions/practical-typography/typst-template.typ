// Typst template for the practical-typography Quarto format (unofficial).
// Typography rules from Practical Typography by Matthew Butterick:
// https://practicaltypography.com
// Rule numbers ("rule 4") refer to his summary of key rules:
// https://practicaltypography.com/summary-of-key-rules.html
//
// Adapted from Quarto's default typst-template.typ; the article() arguments
// are unchanged so that Quarto's typst-show.typ can call it.

// Rules: thin and solid. https://practicaltypography.com/rules-and-borders.html
#let horizontalrule = block(
  above: 1.2em,
  below: 1.2em,
  line(start: (25%, 0%), end: (75%, 0%), stroke: 0.5pt),
)

// Callouts: a thin coloured edge, no filled header and no box. Replaces
// Quarto's definition, with the same arguments.
// https://practicaltypography.com/rules-and-borders.html
#let callout(
  body: [],
  title: "Callout",
  background_color: none,
  icon: none,
  icon_color: black,
  body_background_color: none,
) = block(
  breakable: false,
  width: 100%,
  inset: (left: 0.8em, y: 0.2em),
  stroke: (left: 1pt + icon_color),
  {
    block(below: 0.6em, text(weight: "bold")[
      #if icon != none [#text(icon_color)[#icon] ]#title
    ])
    if body != [] { body }
  },
)

#let article(
  title: none,
  subtitle: none,
  authors: none,
  keywords: (),
  date: none,
  abstract-title: none,
  abstract: none,
  thanks: none,
  cols: 1,
  lang: "en",
  region: "US",
  font: none,
  fontsize: 11pt,
  title-size: 1.4em,
  subtitle-size: 1.1em,
  heading-family: none,
  heading-weight: "bold",
  heading-style: "normal",
  heading-color: black,
  heading-line-height: 0.4em,
  mathfont: none,
  codefont: none,
  linestretch: 1,
  sectionnumbering: none,
  linkcolor: none,
  citecolor: none,
  filecolor: none,
  toc: false,
  toc_title: none,
  toc_depth: none,
  toc_indent: 1.5em,
  lof: false,
  lof-title: none,
  lot: false,
  lot-title: none,
  doc,
) = {
  set document(title: title, keywords: keywords)
  set document(
    author: authors.map(author => content-to-string(author.name)).join(", ", last: " & "),
  ) if authors != none and authors != ()

  // Point size 10-12 pt in print; body text always black; kerning on.
  // Rules 2 and 16. https://practicaltypography.com/point-size.html
  // https://practicaltypography.com/color.html
  set text(
    lang: lang,
    region: region,
    size: fontsize,
    fill: black,
    kerning: true,
    hyphenate: true,
  )
  set text(font: font) if font != none
  show math.equation: set text(font: mathfont) if mathfont != none
  show raw: set text(font: codefont) if codefont != none

  // Line spacing 120-145%: Typst measures leading from the baseline to the
  // cap height of the next line, and XCharter's cap height is 0.671 em, so
  // 0.63 em of leading gives 130%. Rule 3.
  // https://practicaltypography.com/line-spacing.html
  let leading = linestretch * 0.63em

  // Left aligned with hyphenation, and a first-line indent instead of space
  // between paragraphs. Typst indents only a paragraph that follows a
  // paragraph; paragraphs.lua adds the indent after lists, tables and so on.
  // Rules 17 and 18. https://practicaltypography.com/first-line-indents.html
  // https://practicaltypography.com/hyphenation.html
  set par(
    justify: false,
    leading: leading,
    spacing: leading,
    first-line-indent: (amount: 1.5em, all: false),
  )

  // Lists, code blocks and Quarto divs get a little space around them.
  // https://practicaltypography.com/space-above-and-below.html
  set block(spacing: 1em)
  show list: set block(spacing: 1em)
  show enum: set block(spacing: 1em)

  // Headings: smallest size steps, bold, more space above than below,
  // not hyphenated, kept with the next paragraph.
  // https://practicaltypography.com/headings.html
  // https://practicaltypography.com/space-above-and-below.html
  // https://practicaltypography.com/keep-with-next-paragraph.html
  set heading(numbering: sectionnumbering)
  show heading: set text(weight: heading-weight, hyphenate: false)
  show heading: set block(above: 1.8em, below: 0.6em, sticky: true)
  show heading: set text(size: fontsize)
  show heading.where(level: 1): set text(size: fontsize + 1.5pt)
  show heading.where(level: 2): set text(size: fontsize + 1pt)
  show heading.where(level: 3): set text(size: fontsize + 0.5pt)

  // Small caps only when real (XCharter has them), with letterspacing.
  // Rules 14 and 15. https://practicaltypography.com/small-caps.html
  show smallcaps: set text(tracking: 0.06em)

  // Links stay black in print, like the rest of the text.
  // https://practicaltypography.com/color.html
  show link: set text(fill: rgb(content-to-string(linkcolor))) if linkcolor != none
  show ref: set text(fill: rgb(content-to-string(citecolor))) if citecolor != none

  // Block quotations: indented half an inch on each side, a little smaller
  // and tighter, with no quotation marks.
  // https://practicaltypography.com/block-quotations.html
  show quote.where(block: true): it => block(above: 1em, below: 1em, pad(
    left: 0.5in,
    right: 0.5in,
    {
      set text(size: fontsize - 1pt)
      set par(leading: 0.58em, spacing: 0.58em, first-line-indent: 0pt)
      it.body
    },
  ))

  // Lists: hollow bullets. https://practicaltypography.com/bulleted-and-numbered-lists.html
  set list(marker: ([◦], [◦]), body-indent: 0.6em)

  // Tables: borders off, then a thin rule above, under the header and below;
  // padding in the cells; figures that line up.
  // https://practicaltypography.com/tables.html
  // https://practicaltypography.com/rules-and-borders.html
  set table(inset: (x: 0.6em, y: 0.35em), stroke: none)
  set table.hline(stroke: 0.5pt)
  show table: set text(number-width: "tabular")
  show table.cell.where(y: 0): strong
  show table: it => box(stroke: (top: 0.5pt, bottom: 0.5pt), it)

  // Captions and tables sit flush left, like the text. Rule 11.
  // https://practicaltypography.com/centered-text.html
  show figure.where(kind: "quarto-float-tbl"): set align(start)
  show figure.caption: set align(start)

  // The title block is set flush left too. Rule 11.
  let has-title-block = title != none or (authors != none and authors != ()) or date != none or abstract != none
  if has-title-block {
    place(
      top,
      float: true,
      scope: "parent",
      clearance: 2em,
      block(width: 100%)[
        #set par(first-line-indent: 0pt)
        #if title != none {
          block(below: 0.8em)[
            #set par(leading: heading-line-height) if heading-line-height != none
            #set text(font: heading-family) if heading-family != none
            #set text(fill: heading-color) if heading-color != black
            #set text(hyphenate: false)
            #text(size: title-size, weight: heading-weight)[#title #if thanks != none {
              footnote(thanks, numbering: "*")
              counter(footnote).update(n => n - 1)
            }]
            #if subtitle != none {
              parbreak()
              text(size: subtitle-size)[#subtitle]
            }
          ]
        }

        #if authors != none and authors != () {
          let count = authors.len()
          let ncols = calc.min(count, 3)
          grid(
            columns: (1fr,) * ncols,
            row-gutter: 1em,
            ..authors.map(author => {
              author.name
              if author.affiliation != [] { linebreak(); author.affiliation }
              if author.email != [] { linebreak(); author.email }
            })
          )
        }

        #if date != none {
          block(above: 0.4em)[#date]
        }

        #if abstract != none {
          block(above: 1.5em)[
            #text(weight: "bold")[#abstract-title] #h(1em) #abstract
          ]
        }
      ]
    )
  }

  if toc {
    let title = if toc_title == none { auto } else { toc_title }
    block(above: 0em, below: 2em)[
      #outline(title: title, depth: toc_depth, indent: toc_indent);
    ]
  }

  if lof {
    block(above: 0em, below: 2em)[
      #outline(title: lof-title, target: figure.where(kind: "quarto-float-fig"));
    ]
  }

  if lot {
    block(above: 0em, below: 2em)[
      #outline(title: lot-title, target: figure.where(kind: "quarto-float-tbl"));
    ]
  }

  doc
}

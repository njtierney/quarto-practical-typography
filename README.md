# Practical Typography for Quarto (unofficial)

A Quarto theme for HTML, PDF and slides that follows the rules in Matthew Butterick's [*Practical Typography*](https://practicaltypography.com).

## Credit first

Every rule in this theme is Matthew Butterick's. I've only translated them into Quarto settings.

This is an unofficial theme. Butterick hasn't endorsed it, and any mistakes in applying his rules are mine. *Practical Typography* is © 2010–26 Matthew Butterick.

The book is free to read, and Butterick asks readers to [pay for it](https://practicaltypography.com/how-to-pay-for-this-book.html). If this theme is useful to you, the book was more useful first. Please pay for it.

His first piece of advice is to buy a professional font. He designs them: [Equity, Concourse and Triplicate](https://mbtype.com) are the fonts the book itself is set in. The free fonts bundled here are a good second choice, not a replacement.

Each rule below links to the page of the book it comes from. Rule numbers refer to his [summary of key rules](https://practicaltypography.com/summary-of-key-rules.html). The source files cite the same pages, rule by rule, and the compiled CSS carries a credit line.

## Install

```bash
quarto add njtierney/quarto-practical-typography
```

Then pick the formats you want:

```yaml
format:
  practical-typography-html: default
  practical-typography-typst: default
  practical-typography-pdf: default
  practical-typography-revealjs: default
```

For a website or book, put `practical-typography-html` under `format` in `_quarto.yml`.

To start a new document from the template:

```bash
quarto use template njtierney/quarto-practical-typography
```

The HTML pages need to be served, for example with `quarto preview`. Opened straight from disk, the browser blocks Quarto's own scripts.

`practical-typography-pdf` uses LuaLaTeX, and needs the `xcharter` and `plex-otf` packages from CTAN. With TinyTeX:

```bash
tlmgr install xcharter plex-otf
```

`practical-typography-typst` needs nothing extra. Typst comes with Quarto, and the fonts come with the theme.

## The rules, and what the theme does with them

| Rule | Book page | HTML | PDF (Typst and LaTeX) | Slides |
|:-----|:----------|:-----|:----------------------|:-------|
| 2. Body text 15–25 px on screen, 10–12 pt in print | [point size](https://practicaltypography.com/point-size.html), [responsive web design](https://practicaltypography.com/responsive-web-design.html) | 16–21 px, growing with the window | 11 pt | 32 px, the same on every slide |
| 3. Line spacing 120–145% | [line spacing](https://practicaltypography.com/line-spacing.html) | 140% | about 130% | 140% |
| 4. 45–90 characters a line | [line length](https://practicaltypography.com/line-length.html) | column sized for about 70 | 1.75 inch side margins, about 70 | – |
| 5, 6. Good fonts; monospace only for code | [font recommendations](https://practicaltypography.com/font-recommendations.html), [free fonts](https://practicaltypography.com/free-fonts.html), [mixing fonts](https://practicaltypography.com/mixing-fonts.html), [monospaced fonts](https://practicaltypography.com/monospaced-fonts.html) | Charter, Plex Sans for navigation, Plex Mono for code | Charter, Plex Mono for code | Plex Sans Light, Plex Mono |
| 8, 9. Bold or italic, never underline except links | [bold or italic](https://practicaltypography.com/bold-or-italic.html), [underlining](https://practicaltypography.com/underlining.html) | links get colour and a faint thin underline | links are black | as HTML |
| 11. Centre text sparingly | [centered text](https://practicaltypography.com/centered-text.html) | title, captions and tables flush left | title, captions and tables flush left | title slide flush left |
| 14, 15. Real small caps only, letterspaced | [small caps](https://practicaltypography.com/small-caps.html), [letterspacing](https://practicaltypography.com/letterspacing.html) | XCharter's real small caps, 6% letterspacing | same | none (Plex Sans has no small caps) |
| 16. Kerning on | [kerning](https://practicaltypography.com/kerning.html) | on | on | on |
| 17. Indent or space between paragraphs, not both | [space between paragraphs](https://practicaltypography.com/space-between-paragraphs.html), [first-line indents](https://practicaltypography.com/first-line-indents.html) | about 7 pt of space | 1.5 em indent, except after a heading | space |
| 18. Hyphenation | [hyphenation](https://practicaltypography.com/hyphenation.html) | ragged right, hyphenated | ragged right, hyphenated | – |
| 7, 12, 19, 24, 25. Curly quotes, one space, real dashes and ellipses | [straight and curly quotes](https://practicaltypography.com/straight-and-curly-quotes.html), [hyphens and dashes](https://practicaltypography.com/hyphens-and-dashes.html) | Quarto's markdown does these | same, plus `\frenchspacing` in LaTeX | same |
| Headings | [headings](https://practicaltypography.com/headings.html), [space above and below](https://practicaltypography.com/space-above-and-below.html) | bold, small size steps, more space above than below, not hyphenated | same | modest and left aligned |
| Block quotations | [block quotations](https://practicaltypography.com/block-quotations.html) | indented 2.5 em, a little smaller | indented 0.5 inch, a little smaller | as HTML |
| Lists | [bulleted and numbered lists](https://practicaltypography.com/bulleted-and-numbered-lists.html) | hollow bullets | hollow bullets | hollow bullets |
| Tables and rules | [tables](https://practicaltypography.com/tables.html), [rules and borders](https://practicaltypography.com/rules-and-borders.html) | rules above, under the header and below; nothing else | same | same |
| Colour | [color](https://practicaltypography.com/color.html), [websites](https://practicaltypography.com/websites.html) | dark grey text; no big blocks of colour | black text | dark-room colours |
| Slides | [presentations](https://practicaltypography.com/presentations.html) | – | – | pure black background, pale grey thin sans |

## The examples

This repo is also a small Quarto website that shows the theme in every format. To build it and look at it:

```bash
quarto render
quarto preview
```

Run `quarto render` first. It builds both PDFs, so it needs the LaTeX packages above. On its own, `quarto preview` only builds the HTML pages, and the links to the PDFs break.

[`example.qmd`](example.qmd) walks through each rule, with the source link under every section, and measures the line length as you resize the window. It renders to HTML and to both PDFs. [`example-slides.qmd`](example-slides.qmd) does the same for slides.

The site has a page for each format. [`typst.qmd`](typst.qmd), [`latex.qmd`](latex.qmd) and [`slides.qmd`](slides.qmd) show the PDFs and the slides inside the site, so you can look at them without leaving it. [`index.qmd`](index.qmd) is the home page, and [`site.css`](site.css) holds the few styles that belong to the site rather than the theme.

## What the theme can't do

Some rules belong to the writer. The theme can't stop you:

- using bold and italic together (rule 8)
- using an ampersand where "and" would do (rule 20)
- writing (c) instead of © (rule 21)
- using more than one exclamation point in a long document (rule 22)

Two others need a little markdown. Foot and inch marks should stay straight, so escape them: `6\'2\"`. And a § or ¶ should be followed by a nonbreaking space, which markdown writes as a backslash and a space: `§\ 12` (rule 23).

## Dark mode and slides

Butterick doesn't give rules for dark mode. The HTML dark theme follows his advice for presentations in a dark room: grey text, brightened only until it's legible, rather than pure white. It switches with the reader's system setting.

The slides follow the same dark-room advice. He also has advice for slides in a lit room, which I haven't done yet.

## Fonts and licences

The body font is [XCharter](https://ctan.org/pkg/xcharter), Matthew Carter's Charter extended with real small caps and old-style figures by Andrey Panov and Michael Sharpe. Butterick recommends Charter among [free fonts](https://practicaltypography.com/free-fonts.html), and [distributes it himself](https://practicaltypography.com/charter.html). I use XCharter instead because his rule 14 asks for real small caps.

XCharter is under the original Bitstream licence, which allows redistribution as long as the notice stays with the fonts. It's in [`fonts/xcharter/README-XCharter.txt`](_extensions/practical-typography/fonts/xcharter/README-XCharter.txt), and travels into every rendered HTML document with the fonts. BITSTREAM CHARTER is a registered trademark of Bitstream Inc. The web files are converted from the CTAN OTF files.

[IBM Plex](https://github.com/IBM/plex) Sans and Mono were designed for IBM by Mike Abbink, Paul van der Laan and Pieter van Rosmalen at Bold Monday, under the [SIL Open Font License](_extensions/practical-typography/fonts/plex-sans/LICENSE.txt). The files are IBM's own, unchanged.

## Tested with

Quarto 1.11.9, with its bundled Typst 0.15.1, and TeX Live 2026.

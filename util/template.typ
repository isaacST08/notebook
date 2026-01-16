#import "@preview/glossarium:0.5.8": (
  gls, glspl, make-glossary, print-glossary, register-glossary,
)

#import "./title_page.typ": title-page

#let template(
  main-title: [A cool notebook],
  sub-title: none,
  author: [_\<Author\>_],
  date-started: datetime(year: 1970, month: 1, day: 1),
  accent-color: rgb("#CCADFF"),
  glossary-entries: (),
  doc,
) = [
  // **=====================================**
  // ||          <<<<< SETUP >>>>>          ||
  // **=====================================**

  // ----- PAGE -----
  #set page(
    margin: 20mm,
    numbering: "1",
  )

  // ----- HEADINGS -----

  #show heading.where(level: 1): set heading(numbering: "1.1")
  #show heading.where(level: 2): set heading(numbering: "1.1")
  #show heading.where(level: 3): set heading(numbering: "1.1")

  // Set font size and leading space for the headers based on their level.
  #show heading: it => [
    #v(calc.max(0, 12 - 2 * it.level) * 1pt)
    #text(size: calc.max(14, 23 - 2 * it.level) * 1pt, it)
  ]


  // ----- GENERAL -----

  #show figure.caption: set text(style: "italic")


  // Make the header row of tables have the accent colour as the background.
  #set table(fill: (x, y) => if y == 0 { accent-color })

  // Set link colour.
  #show link: set text(fill: rgb("#0062FF"))

  #show terms: set list(marker: ([#move(dy: -3.2pt, sym.arrow.curve.r)],))

  // ----- GLOSSARY -----

  #let getText(e) = {
    let e_keys = e.fields().keys()

    if (e_keys.contains("text")) {
      return e.fields().text
    } else if (e_keys.contains("children") and e.fields().children.len() > 0) {
      for c in e.fields().children {
        let t = getText(c)
        if (t != "") {
          return t
        }
      }
    }

    return ""
  }

  #let acronym(string) = (
    string
      .codepoints()
      .map(s => s.to-unicode())
      .filter(u => 0x0041 <= u and u <= 0x005A)
      .map(u => str.from-unicode(u))
  )
  #let derived_definitions = (
    doc
      .fields()
      .children
      .map(e => e.fields())
      .filter(e => e.keys().contains("term"))
      .map(e => e + (term: getText(e.term)))
      .filter(e => e.term != "")
      .map(e => (
        (
          key: e.term.replace(" ", "_"),
        )
          + (
            if (acronym(e.term).len() > 1) {
              (
                short: acronym(e.term).join(""),
                long: e.term,
              )
            }
          )
          + (
            if (e.description != []) {
              (
                description: e.description,
              )
            }
          )
      ))
  )


  #let extended-glossary-entries = (
    glossary-entries + derived_definitions
  ).sorted(key: e => e.key)
  #show: make-glossary.with(always-long: false)
  #register-glossary(extended-glossary-entries)


  // **=======================================**
  // ||          <<<<< CONTENT >>>>>          ||
  // **=======================================**

  // ----- TITLE PAGE -----

  #title-page(
    main-title,
    sub-title,
    author,
    date-started,
    accent-color,
  )

  // ----- TABLE OF CONTENTS -----

  #outline(
    title: [
      #text(size: 20pt)[Table of Contents]
      #line(start: (-2%, -5pt), length: 104%, stroke: luma(50%))
    ],
  )

  #pagebreak()

  // ----- DOCUMENT -----

  #doc

  // ----- GLOSSARY -----

  #pagebreak()

  = Glossary

  #columns(2)[
    #set list(marker: ([#move(dy: -3.2pt, sym.arrow.curve.r)],), indent: 12pt)
    #print-glossary(
      extended-glossary-entries,

      show-all: true,
    )
  ]
]

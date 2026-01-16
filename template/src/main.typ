#import "@local/notebook:0.1.0": template
#import "./glossary.typ": glossary-entries

#let accent-color = rgb("#CCADFF").rotate(260deg)

#show: template.with(
  main-title: [A cool notebook],
  sub-title: none,
  author: [_\<Author\>_],
  date-started: datetime(year: 1970, month: 1, day: 1),
  accent-color: accent-color,
  glossary-entries: glossary-entries,
)

#import "@local/unsoed-fpik-typst:0.0.1": manuscript
#import "@preview/cmarker:0.1.10"

#show: manuscript.with(
    doc-title: [Panduan Penyusunan Modul Praktikum],
    univ: [Universitas Jenderal Soedirman]
)
#let md = cmarker.render.with(
  html: (
    citet: (attrs, body) => cite(label(attrs.key), form: "prose"),
  ),
)

#md(read("../intro.md"))
#md(read("../spec.md"))

#bibliography("../references.bib")

#import "@preview/ctheorems:1.1.3": *
#let def = thmbox(
  "definicion",
  "Definición",
  stroke: 1pt,
)
#let proposicion = thmbox(
  "proposicion",
  "Proposición",
  // fill: rgb("#fff7d9"),
  stroke: (dash: "dashed"),
)
#let teorema = thmbox(
  "teorema",
  "Teorema",
  // fill: rgb("#fff7d9"),
  stroke: (dash: "solid", thickness: 2pt),
)
#let observacion = thmbox(
  "observacion",
  "Observación",
  stroke: (dash: "dotted", thickness: 1pt),
)

#let demo = thmproof(
  "demostracion",
  "Demostración",
)

#let ex = thmbox(
  "ejercicio",
  "Ejercicio"
)
#let ejemplo = thmbox(
  "ejemplo",
  "Ejemplo",
)

#let gl = $lambda$
#let ga = $alpha$
#let gb = $beta$
#let xx = $times$

#let span(..elements) = $lr(chevron.l #elements.pos().join(", ") chevron.r)$
#let cnj(b) = $overline(#b)$
#let prose(key) = cite(key, form: "prose")
#let author(key) = cite(key, form: "author")

$
  #span()
$
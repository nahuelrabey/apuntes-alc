#import "@preview/physica:0.9.7": *
#import "utils.typ":*

#let elemento_neutro = proposicion[
  Sea $(*,A)$ un grupo, entonces el elemento neutro es único
]

#let inverso = proposicion[
  Sea $(*,A)$ un grupo abeliano, entonces $exists! a^(-1) in A: a*a^(-1) = e, forall a in A$
]

#let elemento_absorbente = proposicion[
  Sea $(A,+,dot)$ un anillo, y $0$ es el elemento neutro de $+$. Entonces $0 dot a = 0, forall a in A$.
] 

#let cuerpo_es_domint = proposicion[
  Todo cuerpo $(K,+,dot)$ es un dominio de integridad
]

#let prop_evec = proposicion[
  Propiedades de un $K$-espacio vectorial.
  + $0 dot v = vb(0)$
  + $(-1)v = -v$
]

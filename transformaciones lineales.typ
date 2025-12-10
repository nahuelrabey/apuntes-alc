#import "utils.typ" : *
#import "props.typ" : *
#import "@preview/ctheorems:1.1.3": *
#show : thmrules

#set heading(numbering: "1.")

Basado en los apuntes de #prose(<acosta_alc>), a no ser que se aclare lo contrario

= Transformaciones Lineales

#def[
  Sean $V,W$ e-vectoriales y $f: V -> W$, se le dice "transformación lineal" si cumple las siguientes propiedades

  + $f(v+w) = f(v) + f(w)$
  + $f(ga v) = ga f(v)$
]

#proposicion[
  La multiplicación matricial es una transformación lineal
] <mat_mul_TL>

#demo([de @mat_mul_TL])[
  + $A(B+C) =A B + A C$
  + $A(ga B) = ga A B$
]

#ex[
  Escribir la tl $f: RR^2 -> RR^3$ cómo una multiplicación matricial
  $
    f(x_1,x_2) &= mat(
      3x_1;x_2-x_1;x_2+2x_1
    )\
    &=vec(3,-1,2)x_1+vec(0,1,1)x_2 \
    &= mat(
      3,0;
      -1,1;
      2,1
    ) vec(x_1,x_2)
  $
  $
    T_f = mat(
      3,0;-1,1;2,1
    ) 
  $
]

#proposicion[
  Sea $B = {v_1,...,v_n}$ una base de $V$, podemos definir una t.l definiendo la imagen de cada una de sus bases.
]

#demo[
  
  Por definición, tenemos que un vector en base $B$ se expresa de la siguiente forma en base canónica
  $
    w &= (w_1,...,w_n)_B = sum_(k = 1)^n w_k va(v_k)\
  $
  Luego, aplicando la t.l
  $
    f(w) &= f(sum_(k = 1)^n w_k va(v_k))\
  $
  y usando sus propiedades, llegamos a la siguiente expresión
  $
    f(w) &= sum_(k = 1)^n w_k f(va(v_k))\
  $

  Sólo hace falta definir la imagen de $v_k, 1<=k<=n$
]

#observacion[
  Podemos ir un poquito más lejos

  $
    f(w_(B)) = mat(
      |,...,|;
      f(v_1),...,f(v_n);
      |,...,|
    ) vec(w_1,dots.v,w_n)
  $
]

#def[
  Sea $f: KK^n -> KK^m \/ f(x) = A x$, definimos la *imagen* cómo

  $
    Im(f) = {b in KK^m : exists x in KK^n, f(x)=b}\
    Im(A) = {b in KK^m : exists x in KK^n, A x=b}
  $
]

#def[
  Sea $f: KK^n -> KK^m \/ f(x) = A x$, definimos al *nucleo* cómo

  $
    ker(f) = {x in KK^n : f(x) = 0}\
    ker(A) = {x in KK^n : A x = 0}
  $
]

#proposicion[
  Sea $A$ la matriz  de una t.l
  $
    rank(A) = dim(Im(A))
  $
]

#teorema("de la Dimensión")[
  Sea $A in KK^(m xx n)$ 

  #text(fill: blue)[*COMPLETAR*]
]

#bibliography("bilbliografia.bib")
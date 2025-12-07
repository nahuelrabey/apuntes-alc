#import "@preview/physica:0.9.7": *
#import "utils.typ":*
#title[Sistemas de Ecuaciones (otro)]
Apunte a partir de las notas oficiales de la cátedra @acosta_alc. Capaz podría mergear con el archivo anterior, pero eso lo voy a hacer después, cómo un ejercicio de sintetización.

#set heading(numbering: "1.")

= Triangulación de un sistema
$
S = cases(
  x_1 + 2x_2 - x_3 = 1,
  2x_1 + 4x_2 + 3x_3 = 4,
  3x_3 = 6
)  \
$
Lo cual equivale a
$
mat(
  1,2,-1,1;
  2,4,3,4;
  3,0,0,6;
  augment:#3,
)  
$
Lo cual puede ser reducido, a partir de operaciones de suma, resta y multiplicación por escalar en cada fila a

$
  mat(
    1, 2, -1,-1;
    0,0,3,6;
    0,0,0,0;
    augment:#3
  )
$

Esto nos da un sistema equivalente a $S$; por lo tanto
$
  &S = cases(
    x_1 + 2x_2 -x_3 = -1,
    x_3 = 2
   ) }\
  &S = {(x_1,x_2,x_3) in RR^3 : x_1 + 2x_2=1}
$

Es decir
$
  S = {(1-2x_2,x_2,x_3) in RR^3}
$

Que también equivale a
$
  S = vec(-2,1,0)gl_1 + vec(0,0,1) gl_2 + vec(1,0,0)
$

O bien
$
  S = span(
    vec(-2,1,0)
    vec(0,0,1)
    vec(1,0,0)
  ) + vec(1,0,0)
$

El apunte @acosta_alc define "Row Echelon Form" cómo algo idéntico a la matriz triangulada, algo de lo cual dudaba cuando leía @lay2016

= Tipos de sistemas

== Compatible 
=== Determinado
$
  mat(
    a_1,a_2,a_3,b_1;
    0,a_2,a_3,b_2;
    0,0,a_3,b_3
  )
$
=== Indeterminado
$
  mat(
    a_1,a_2,a_3,b_1;
    0,a_2,a_3,b_2;
    0,0,0,0;
  )
$
== Incompatible
$
  mat(
    a_1,a_2,a_3,b_1;
    0,a_2,a_3,b_2;
    0,0,0,b_3;
  )
$

#bibliography("bilbliografia.bib", style:"apa")
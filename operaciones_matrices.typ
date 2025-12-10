#import "utils.typ" : *
#import "props.typ" : *
#import "@preview/ctheorems:1.1.3": *
#show : thmrules
#set heading(numbering: "1.")

Apuntes de #prose(<acosta_alc>)

= Matrices

#def[
  Sean $A,B in KK^(m,n)$, definimos la suma $C = A + B$ tal que
  $
    c_(i,j) = a_(i,j) + b_(i,j)
  $
]

#def[
  Sea $A in KK^(m xx n), B in KK^(n,p)$, definimos al producto $C = A B$ como
  $
    c_(i,j) = sum_(k = 1)^(n) a_(i,k)b_(k,j)
  $
]

#def[
  Sea $A in KK^(m xx n)$, definimos $A^T in KK^(n xx m)$ cómo la matriz transpuesta tal que

  $
    (A^T)_(i,j) = (A)_(j,i)
  $
]

#proposicion[ 
  Propiedades de la transposición
  + $(A^T)^T =  A$
  + $(A B)^T = A^T B^T$
]

#def[
  Sea $A in KK^(m xx n)$, definimos $cnj(A) = [cnj(a_(i,j))]$
]

#def[
  Sea $A in KK^(m xx n)$, definimos la transpuesta conjugada $A^*$ tal que
  $
    A^* = cnj(A^T)
  $
]

#proposicion[
  Propiedades de la transposición conjugada

  + $(A^*)^* = A$
  + Si $KK = RR => A^* = A^T$
  + $(A B)^*=A^* B^*$
  + $(ga A + gb B)^* = cnj(ga)A^* + cnj(gb)B^*$
]

#def[
  El rango de una matriz es su cantidad máxima de filas o columnas linealmente independientes

  Se calcula contando triangulando la matriz y contando la cantidad de filas no-nulas.
]

#proposicion[
  En una matriz, la máxima cantidad de filas linealmente independientes coincide con la máxima cantidad de columnas linealmente independentes 
]

#proposicion[
  El espacio vectorial generado por las filas antes o después de triangular es el mismo
]

#proposicion[
  Si el rango de una matriz coincide con la cantidad de filas; el sistema de ecuaciones que represente tendrá siempre solución.

  Es decir, si el rango de la matriz adjunta a un sistema de ecuaciones coincide con la cantidad de ecuciones del mismo, el sistema siempre tiene solución.
]

#proposicion[
  Sea $A in KK^(n xx n)$ y $rank(A) = n$, entonces $A b = x$ tiene una única solución.
]

#proposicion[
  Propiedades del rango

  Sea $A in KK^(m xx n), B in KK^(n xx p)$

  + $rank(A)=rank(A^T)=rank(A A^T) = rank(A^T A)$
  + $rank(A B) <= min{rank(A),rank(B)}$
  + $rank(B) = n => rank(A B) = rank(A)$
]

#def[
  Sea $A in RR^(n xx n)$ decimos que es inversible si $exists A^(-1) in RR^(n xx n)$ tal que 
  $
    A A^(-1) = I_n = A^(-1)A
  $
]

#def[
  Sea $A in RR^(n xx n)$ tal que $exists.not A^(-1)$, entonces es una *matriz singular*
]

#def[
  Sea $A in RR^(n xx n)$ definimos a $tr(A)$, la traza de $A$, cómo
  $
    tr(A) = sum_(k = 1)^(n) a_(k,k)
  $
]

#proposicion[
  Sean $A,B in RR^(n xx n)$
  + $tr(A^T) = tr(A)$
  + $tr(A+B) = tr(A) + tr(B)$
]

_*Dos definiciones de determinante*:_
#def[
  @acosta_alc
  Sea $A in RR^(n xx n)$, definimos su determinante tal que:
  $
    det(A) = cases(
      a_(1,1) &" si " n = 1,
      sum_(j=1)^n (-1)^(i+j)a_(i,j)det(M_(i,j)) &" si" n > 1
    )
  $

  Dónde $M_(i,j) in RR^((n-1) xx (n-1))$ se obtiene eliminando la fila $(i,j)$ de $A$
]

#def[
  @jeronimo2008algebra 
  Sea $A in KK^(n xx n)$, definimos su determinante tal que:
  $
    det(A) = sum_(k = 1)^(n) (-1)^(k+1) a_(k,1) det(A(1|k))\
    det(A) = sum_(k = 1)^(n) (-1)^(k+1) a_(1,k) det(A(k|1))
  $
]

#observacion[
  La notación definición de #prose(<jeronimo2008algebra>) parece más  clara, pues no hay dos índices dando vueltas. Sin embargo, la de #prose(<acosta_alc>) es más general
]

#proposicion[
  Propiedades del determinante, dónde $A_k$ es la k-ésima fila de $A$\

  + $
    det(A) = det(A^T)
    $
  + $
    det vec(A_1,dots.v,ga A_k, dots.v,A_n) = ga det(A)
    $
  + $
    det vec(A_1,dots.v,A_k + gb A_k, dots.v,A_n) = ga det(A)
    $
  + $
    det vec(A_1,dots.v,A_k,A_p, dots.v,A_n) = - det vec(A_1,dots.v,A_p,A_k, dots.v,A_n)
    $
  + $det(ga A) = ga^n det(A)$
  + $det(-A) = (-1)^n det(A)$
]

#proposicion[
  + Si $A$ tiene dos filas iguales, entonces $det(A)=0$
    $
    det vec(A_1,dots.v,A_k,A_k, dots.v,A_n) = 0
    $

  + Si $A$ tiene una fila de ceros, entoces $det(A) = 0$
    $
    det vec(A_1,dots.v,vb(0),dots.v,A_n) = 0
    $

  + $det(A)=0$ sí $A$ es singular
    $
    det(A) = 0 <=> exists.not A^(-1)
    $
]

#proposicion[
  Si $A,B in RR^(n xx n)$, entonces
  $
    det(A B) = det(A) det(B)
  $
]

#proposicion[
  Si $A in RR^(n xx n)$ es diagonal superior o inferior, entonces 
  $
  det(A) = det mat(
    a_(1,1),...,a_(1,n);
    0,dots.down,dots.v;
    0,0,a_(n,n)
  ) = product_(k = 1)^n a_(k,k)
  $
]


#bibliography("bilbliografia.bib") 
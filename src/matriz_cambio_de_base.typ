#import "utils.typ" : *
#import "props.typ" : *
#import "@preview/ctheorems:1.1.3": *
#show : thmrules
#set heading(numbering: "1.")

#def[
  Sea $B = {v_1,...,v_n} subset KK^(n)$ una base de $n$-dimensiones y $(w)_B = (w_1,...,w_n) $ un vector expresado en la base $B$, definimos la matriz de cambio de base tal que

  $
    C_(B E) = mat(
      |,,|;
      v_1,...,v_n;
      |,,|
    )
  $

  Pues
  $
    C_(B E)(w)_B &= (w)_E\
  $ 
  _Desde ahora, cualquier vector del que no se especifique su base, asumo que está en base canónica_
  $
    C_(B E)(w)_B &= w 
  $ 

]

#ex[
  Dada la base $B = {1,(x-1),(x-1)^2} subset RR[x]_2$ y el polinomio $p(x) = (7,-2,1)_B$ hayar las coordenadas de $p$ en la base canónica de $RR[x]_2$
]

Notemos que $RR[x]_2 = {1,x,x^2}$. Además
$
  C_(B E) = mat(1,(x-1),(x-1)^2)
$

Luego, 
$
  p(x) &= mat(1,(x-1),(x-1)^2) dot vec(
    7,-2,1
  )\
  p(x) &= 7 -2(x-1) + x^2 -2x + 1\
       &= 7 -2x + 2 + x^2 -2x +1\
       &= 10 -4x +x^2\
       &= (10,-4,1)_(RR[x]_2)

$

#proposicion[
  La matriz $C_(B E)$ es inversible
] <cbe-inv>

#demo([de @cbe-inv])[
  Cómo $B$ es una base, los vectores ${v_1,...,v_n}$ son l.i. Por lo tanto todas las columnas de $C_(B E)$ son li, y finalmente $rank(C_(B E)) = n$, tiene rango completo, con lo cual $A x = I_n$ tiene solución única, y es $A^(-1)$. Es decir, existe la matriz inversa.
]

#proposicion[
  Sea $B = {v_1,...,v_n} subset KK^(n)$ una base de $n$-dimensiones.

  Sea $C_(B E)$ la matriz de cambio de base de $E -> B$. Entonces $C_(E B) = (C_(B E))^(-1)$ es la matriz de cambio de base de $B -> E$
] <ceb>

#demo([de @ceb])[

  Sea $v = (v_1,...v_n) in KK^(n)$. Sea $B = {w_1,...,w_n}$ una base de $KK^n$, queremos hayar $(v)_B=a_i,...,a_n$ tal que

  $
    sum(i=1)^(n) a_i w_i &= v\
    mat(
      |,,|;
      v_1,...,v_n;
      |,,|
    ) (v)_B &= v\
    C_(B E)(v)_B &= v\
    (v)_B &= (C_(B E))^(-1)v\
    (v)_B &= C_(E B)v
  $

  Que es la definición de matriz de cambio de base de $E -> B$
]

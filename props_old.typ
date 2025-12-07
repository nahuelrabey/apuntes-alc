#import "@preview/physica:0.9.7": *
#import "@preview/ctheorems:1.1.3": *
#show : thmrules
#import "utils.typ":*

No me acuerdo cual era el objetivo de este documento. Debería deprecarlo

#proposicion()[
  Dado un sistema lineal homogéneo, las siguientes operaciones dan a sistemas equivalente:
  + Intercambiar ecuaciones de lugar
  + Multiplicar una ecuación por una constante *no nula*
  + Reemplazar una ecuación por ella misma más un múltiplo de otra

  Observación: Si aplicamos estas operaciones a la matriz asociada al sistema, también obtenemos un sistema equivalente
] <p1>

#teorema()[
  Utilizando la @p1 podemos crear una matriz triangular superior tal que $a_(i,j) = 0 forall i<j$ equivalente a cualquier sistema de ecuaciones.
]

#teorema()[
  Sea $H$ un sistema lineal homogéneo de $n$ ecuaciones con $m$ incógnitas. Supongamos que $n < m$. Entonces existe un $x in KK^m, x!=0$  que es solución del sistema
]

#teorema()[
  Sea $A in KK^(n times n)$ la matriz T.S. equivalente a un sistema de ecuaciones, tal que $a_(i,i) != 0 forall 1<=i<=n$, entonces el sistema tiene una única solución $va(x) = 0$
]

#def()[
  Decimos que es un sistema *no* homogéneo cuando tiene la siguiente forma:
  $
    cases(
      a_(1,1)x_1 + ... + a_(1,n) = b_1,
      dots.v,
      a_(m,1)x_1 + ... + a_(m,n) = b_m
    )
  $

  Con $b_i != 0$, $forall 1<=i<=m$
]

#proposicion()[
  
]
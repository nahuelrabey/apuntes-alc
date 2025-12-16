#import "@preview/physica:0.9.7": *
= Sistemas de ecuaciones

== Intro: ecuaciones
Notemos que un ecuación lineal tiene la siguiente forma:
$
  sum_i^n a_i x_i = C
$

Dónde $a_i$ es un coeficiente, $x_i$ una variable y $C$ una constante.

Puede tener una o varias soluciones.

¿Cuando tiene una sóla solución? Cuando tenemos una sóla variable

$
  a x = C
$

En este caso, $x = C/a$ es solución única.

¿Cuando tenemos varias soluciones? Cuando tenemos varias variables

$
  a x_1 + b x_2 = C
$

Exploremos esta expresión

$
  x_1 = (C - b x_2)/a
$

$
  a(C - b x_2)/a + b x_2 = C\
  C - b x_2 + b x_2 = C\
  C = C
$

Notemos que llegamos a una tautología, particularmente $x_1 = (C-b x_2) 1/a$ y $x_2 in RR$ son todas las soluciones, es decir

$
  (x_1,x_2) = ((C-b x_2)/a, x_2) = x_2 (-b/a,1) + (C/a,0)
$

es la recta que contiene todas las soluciones a la ecuación anterior

== Ahora sí, sistemas
Tienen la siguiente forma
$
  cases(
    sum_(i=1)^n a_(i,1) x_i = b_1,
    dots.v,
    sum_(i=1)^n a_(i,m) x_i = b_m,
    )
$

Lo cual es equivalente a igualar dos vectores

$
  mat(
    sum_(i=1)^n a_(i,1) x_i;
    dots.v;
    sum_(i=1)^n a_(i,m) x_i;
    )
  =
  mat(
    b_1;dots.v;b_m
  )
$

Lo cual, puede expresarse cómo una ecuación de matriz
$
  mat(
    a_(1,1), ..., a_(1,n);
    dots.v, dots.down, dots.v;
    a_(m,1), ..., a_(m,n);
  ) dot mat(x_1;dots.v;x_n) = mat(b_1;dots.v;b_n)\
  A dot x = b
$

Finalmente, esta expresión puede operarse utilizando operaciones entre filas, con lo cuál pueden ocurrir una serie de situaciones.

== Sistemas Homogénenos

Sistemas cuya pinta es $A dot va(x) = va(0)$

=== Matriz $RR^(n times n)$ (cuadrada)

Es posible encontrar una REF, es decir, algo con la pinta tal que
$
  mat(
    a'_(1,1),a_(1,2),...,a_(1,n-1),a'_(1,n);
    0, a_(2,2), dots, dots.v, dots.v;
    dots.v,dots.v, dots.down, dots.v,dots.v;
    0,0,...,a'_(n-1,n-1),a'_(n-1,n);
    0,0,...,0,a'_(n,n);
  ) va(x) = mat(
    0;
    dots.v;
    dots.v;
    dots.v;
    0
  )
$
Tiene siempre la siguiente forma $a_(i,j) = 0, forall i<j$.

Notemos que en este caso, la solución es $va(x) = va(0)$. Vamos reemplazando 

$
     &a'_(n,n) = 0 => x_(n,n) = 0\
  => &a'_(n-1,n-1)x_(n-1) + a'_(n-1,n)x_(n) = a'_(n-1,n-1) x_(n-1) = 0\
  => &x_(n) = 0 and x_(n-1) = 0\
  therefore &(x_1,...,x_n) = va(0)
$

// Notemos que la última expresión implica que $a'_(n,n)x_n = b'_n$. Particularmente, si $a'_(n,n) = 0 and b'_n = 0 => x_n = b'_n/0$, lo cual es indefinido, y por lo tanto, el sistema no tiene solución.

=== Matriz $RR^(m times n), n>m$ (cuadrada ancha)

Tiene más columnas que filas. Es posible encontrar una REF, es decir una triangulación, tal que tenga la siguiente forma:

$
  mat(
    a'_(1,1),a_(1,2),...,a_(1,n-1),a'_(1,n);
    0, a_(2,2), dots, dots.v, dots.v;
    dots.v,dots.v, dots.down, dots.v,dots.v;
    0,0,...,a'_(m,n-1),a'_(m,n);
  ) va(x) = mat(
    0;
    dots.v;
    dots.v;
    0
  )
$


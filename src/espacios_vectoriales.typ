#import "@preview/physica:0.9.7": *
#import "@preview/ctheorems:1.1.3": *
#show : thmrules
#import "utils.typ" : *

Apunte a partir de las notas de ALC @acosta_alc

#set heading(numbering: "1.")

= Espacios Vectoriales
// Agregar propiedades (que japa, pero hacelo a partir de #author(<jeronimo2008algebra>))

Se define axiomáticamente, de la siguiente forma:
#def[
  Decimos que $U$ es un espacio vectorial sobre $KK$ (un cuerpo) sí cumple las siguientes propiedades:
  + $u + (v + w) = (u + v) + w$
  + $u + v = v + u$
  + $exists vb(0) in U : 0+u = u$
  + $forall v in U, exists -v : v - v = vb(0)$
  + $ga(b v) = (ga b)v$
  + $1v = v$, dónde $1$ es elemento neutro de $KK$
]

#ejemplo[
Los siguientes son espacios vectoriales

+ $bb(K)^n$, es un $bb(K)$ espacio vectorial.
+ $bb(K)^(m times n)$, el conjunto de matrices, es un $bb(K)$ espacio vectorial.
+ $bb(K)[x]$ el conjunto de todos los polinomios en una variable a coeficientes reales o complejos.
+ $bb(R)[x]_d$, el conjunto de polinomios en una variable de grado menor o igual que $d$.
+ $(a_1, a_2, a_3, dots)$, el conjunto de sucesiones infinitas de números reales o complejos.
+ $bb(K)$ es un $bb(K)$ espacio vectorial. Pero note que $bb(C)$ también es un $bb(R)$ espacio vectorial.

*_Desafío_*: Demostrar porqué lo son. Buscar primero ayuda en #prose(<jeronimo2008algebra>)
]

== Subespacios Vectoriales
#def[
  Sea $V$ un espacio vectorial, decimos que $U subset V$ es un subespacio sí 
  + $vb(0) in U$
  + $forall a,b in U => a+b in U$
  + $forall a in U, ga in KK => ga a in U$
]

== Conjuntos Generadores
#def[
  Sea ${v_1,...,v_n} subset KK^n$, decimos que son *linealmente independientes* sí

  $
    sum_(k = 1)^n a_i v_i = 0 <=> a_i=0
  $
]

#observacion[
  Lo anterior es equivalente a
  $
    mat(
      |, ..., |;
      v_1,...,v_n;
      |,...,|
    ) vec(a_1,dots.v,a_n)= 0 <=> vec(a_1,dots.v,a) = vb(0)
  $

  Esto tiene muchas implicancias

  *TAREA*: escribir un texto, importante las proposiciones y definiciones correspondientes, sobre la relación entre el determinante, vectores L.I, y un par de cosas más.
]

#def([Espacio vectorial generado por generadores])[
  
  Dado un conjunto de vectores ${v_1,...,v_n} subset KK^n$, decimos que el conjunto de todas las combinaciones lineales de ellos
  $
    span(v_1, dots, v_2) = {sum_(i=0)^(n)a_i v_i : a_i in KK} subset KK^n
  $
  Es un subespacio de $KK^n$ generado por ${v_1,...,v_n}$
]

#proposicion("Unicidad de las Coordenadas")[
  Si los vectores ${v_1,...,v_n}$ son l.i, cualquier elemento de $U = span(v_1,...,v_n)$ se escribe *de forma única* cómo combinación lineal de ${v_1,...,v_n}$
]

#demo[
  
  Supongamos que $w subset U : w $ puede escribirse de dos formas distintas
  $
    w = sum_(i=1)^n a_i v_i \
    w = sum_(i=1)^n b_i v_i \
  $
  Luego, vale que
  $
    sum_(i=1)^n a_i v_i &= sum_(i=1)^n b_i v_i \
    sum_(i=1)^n (a_i-b_i) v_i &= 0
  $

  Cómo $a_i != b_i => a_i - b_i != 0$, pero esto contradice que $v_i$ sean l.i. Con lo cuál, llegamos a un absurdo, y nuestra suposición es falsa. Por lo tanto, debe ocurrir que $w$ tenga una única forma de escribirse

  // Pero, cómo $v_i$ son vectores l.i, la única forma de que lo anterior ocurra es si $a_i-b_i = 0, forall i$. Por lo tanto
  // $
  //   a_i-b_i = 0 <=> a_i = b_i
  // $
]

#def[
  Si $cal(B) = {v_1,...,v_n} subset VV$ es un conjunto de vectores l.i, decimos que $cal(B)$ es una base de $span(v_1,...,v_n)$
]

#proposicion("Lema de Intercambio")[
  
  Si $cal(B)={v_1,...,v_n}$ es una base de $V$ y $w in V-{0}$, entonces $exists i: 1<=i<=n$ tal que reemplazando $v_i$ por $w$, $cal(B)$ seguiría siendo una base de $V$

  _Reformulación mía_

  Si $cal(B)={v_1,...,v_n}$ es una base de $V$ y $w in V$, entonces $exists i: 1<=i<=n$ tal que $cal(B') = {v_1,...,v_i <-> w,...,v_n}$ es también una base de $V$. Es decir $span(cal(B')) = span(cal(B)) = V$

]

#demo[
  
  Sabemos que $w = sum a_i v_i$. Cómo $w != 0$, entonces $exists a_k != 0$. Luego
  $
    v_k = 1/a_k (sum_(i!=k)a_i v_i + w)
  $
  Por lo tanto, $span({v_(i!=k)} union {w}) = V$, pues genera los vectores de la base $cal(B)$. Debemos mostrar que $cal(B')$ es una base, para eso debe cumplirse que
  $
    b_1 v_1 + ... + b_k w + ... b_n v_n = 0 <=> (b_1,...,b_n) = 0
  $

  Si $b_k = 0$, entonces encontramos que son vectores l.i, luego son base.

  Si $b_k != 0$, entonces
  $
    w = 1/b_k (sum_(i!=k)b_i v_i)
  $
  Con lo cual, tenemos una forma de describir $w$ en base $cal(B)$ distinta a la original, lo cual es absurdo porque contradice la unicidad de las coordenadas.

  Por lo tanto $b_i = 0, forall i$ y demostramos que es una base l.i que genera $V$, luego $cal(B')$ es una base.
]

#observacion[
  Me gustaría demostrar que si un conjunto de vectores genera la base de un espacio vectorial, entonces también genera el mismo espacio vectorial.
]

#proposicion[
  Dado un espacio vectorial $V$, sea $cal(B) = {v_1,...,v_s}$ una base de $V$, y sea $cal(B')$ otra base de $V$, entonces tienen la misma cantidad de elementos.

  _En una notación con cardinales_\
  Dado un espacio vectorial $V$, sea $cal(B) = {v_1,...,v_s}$ una base de $V$, y sea $cal(B')$ otra base de $V$, entonces $hash cal(B) = hash cal(B') = s$

]

#demo[
  
  Sean $cal(B) = {v_1,...,v_s}$ y $cal(B')={w_1,...,w_p}$.

  Supongamos $k < s and k < p$.

  Si reemplazamos los primeros $k$-elementos de $cal(B)$ por los de $cal(B')$ obtenemos
  $
    {w_1,...,w_k,v_(k+1),...,v_s}
  $
  que por el Lema de Intercambio, es una base de $V$

  _*esta demo es muy compleja, habría que leer bastante para entenderla, la dejo para el final de la semana*_

]

#def("Dimensión de un Espacio Vectorial")[
  
  Si tenemos una base $cal(B) = {v_1,...,v_s}$, con $s$ elementos, de $V$, entonces la dimensión de $V$ es $s$:
  $
    dim(V) = s
  $
]

#proposicion[
  Todo $KK$-espacio vectorial con $dim = n$, es *isomorfo* a $KK^n$ cómo espacio vectorial
]

#ejemplo[
  - $KK^(m xx n) equiv KK^n$
  - $RR[x]_d equiv KK^n$
]

#ex[

  Sea $V$ un e.v tal que $dim(V) = n$, demostrar lo siguiente:
  #set enum(numbering: "a.")
  + Un conjunto $S subset V$ con menos de $n$-elementos no puede generar todo $V$.
  + Si $B subset V$ es un conjunto l.i de $n$-elementos, entonces $B$ es una base de $V$.
  + Un conjunto $S subset V$ con más de $n$-elementos no puede ser linealmente independiente.
]



#bibliography("bilbliografia.bib", style: "apa")
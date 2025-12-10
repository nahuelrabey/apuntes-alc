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



#bibliography("bilbliografia.bib", style: "apa")
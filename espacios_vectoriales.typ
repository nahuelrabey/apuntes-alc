#import "@preview/physica:0.9.7": *
#import "@preview/ctheorems:1.1.3": *
#show : thmrules
#import "utils.typ" : *

Apunte a partir de las notas de ALC @acosta_alc

#set heading(numbering: "1.")
= Cuerpos
Definir cuerpos y etc. Ver #prose(<jeronimo2008algebra>)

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

== Ejemplos de espacios vectoriales
// Lista numerada con contenido matemático

Desafío: Demostrar porqué lo son. Buscar primero ayuda en #prose(<jeronimo2008algebra>)

+ $bb(K)^n$, es un $bb(K)$ espacio vectorial.
+ $bb(K)^(m times n)$, el conjunto de matrices, es un $bb(K)$ espacio vectorial.
+ $bb(K)[x]$ el conjunto de todos los polinomios en una variable a coeficientes reales o complejos.
+ $bb(R)[x]_d$, el conjunto de polinomios en una variable de grado menor o igual que $d$.
+ $(a_1, a_2, a_3, dots)$, el conjunto de sucesiones infinitas de números reales o complejos.
+ $bb(K)$ es un $bb(K)$ espacio vectorial. Pero note que $bb(C)$ también es un $bb(R)$ espacio vectorial.

= Subespacios Vectoriales
#def[
  Sea $V$ un espacio vectorial, decimos que $U subset V$ es un subespacio sí 
  + $vb(0) in U$
  + $forall a,b in U => a+b in U$
  + $forall a in U, ga in KK => ga a in U$
]
#bibliography("bilbliografia.bib", style: "apa")
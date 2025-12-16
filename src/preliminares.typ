#import "@preview/ctheorems:1.1.3": *
#import "utils.typ": *
#import "props.typ": *
#import "@preview/physica:0.9.7": *

#show: thmrules
#set heading(numbering: "1.")

= Preliminares
Se utilizaran los apuntes de #prose(<jeronimo2008algebra>), a no ser que se indique lo contrario

== Cuerpos

#def[
  Sea $A$ un conjunto y $* : A xx A -> A$ una operación. Decimos que $(A,*)$ es un grupo sí, $forall a,b,c in A$:

  + $a*(b*c)=(a*b)*c$ (asociatividad)
  + $exists e in A: e*a = e$ (tiene un elemento neutro)
  + $exists a^(-1) in A: a^(-1)*a = e$ (tiene un elemento inverso)
]<group>

#elemento_neutro <eneu>

#demo([of @eneu])[
  Supongamos que existen dos elementos neutros distintos.

  Luego $e_1 = e_1 * e_2 = e_2$.

  Por lo tanto, $e_1 = e_2$, lo cual es una contradicción.

  Porlo tanto, ambos son iguales. Por lo tanto, el elemento neutro es único.
]

#def[
  Sea $A$ y $*: A xx A -> A$ una operación. Decimos que $(A,*)$ es un grupo abeliano si cumple @group y $forall a,b in A: a*b = b*a$
]<abelian>

#inverso<inv>

#demo([de @inv])[

  Supongamos que $ga$ y $gb$ son inversos de $c in A$ y $e$ el elemento neutro.

  Luego $ga = e * ga = (gb * c) * ga = gb * (c*ga) = gb * e = gb$

  Por lo tanto, $ga = gb$.

  Por lo tanto, el elemento inverso es único.
]

#def[
  Decimos que $(A,+,dot)$ es un anillo sí, $forall a,b,c in A$ se cumple:
  + $(A,+)$ es grupo.
  + $dot$ es asociativa y tiene elemento neutro.
  + $(a+b)dot c = a dot b + a dot c$
  + $a dot (b+c) = b dot a + c dot a$
  #footnote[Tengo la leve sensación que @anillo, en sus propiedades 3 y 4 puede estar mejor resumidas. Debería buscar un libro que lo tenga (y en realidad, si me animo, hacer una demostración)]
] <anillo>

#def[
  Decimos que $(A,+,dot)$ es un anillo conmutativo sí:
  + $(A,+,dot)$ es anillo.
  + $dot$ es conmutativa.
]

#observacion[
  Si $(A,.)$ y $(A,+)$ son grupos abelianos, entonces $(A,+,dot)$ es un anillo conmutativo.
]

#let elemento_absorbente = proposicion[
  Sea $(A,+,dot)$ un anillo, y $0$ es el elemento neutro de $+$. Entonces $0 dot a = 0, forall a in A$.
] 

#elemento_absorbente <zero>

#demo([de @zero])[
  Notemos que $0 dot a = (0+0) dot a = 0 dot a + 0 dot a$

  Si $b + 0 dot a = 0$, es decir, $b$ es el inverso de $0 dot a$ en $+$, entonces

  $
    0 = b + 0 dot a = b + 0 dot a + 0 dot a = 0 dot a
  $

  Luego, $0 dot a = 0$, tal cómo se quería mostrar.
]

#observacion[
  Si $(A,+,*)$ no vale siempre que

  $a*b = 0 => a=0 or b=0$

  Ejemplo en $ZZ_4$:
  $
    2 dot 2 = 0 and 2!=0
  $
]

#def[
  Si $(A,+,dot)$ es un anillo conmutativo, lo llamamos *dominio íntegro* sí

  $
    a dot b = 0 => a = 0 or b = 0
  $
]

#def[
  Si $(K,+,dot)$ es un *cuerpo* sí:
  + $(K,+)$ es grupo abeliano 
  + $(K-{0},dot)$ es grupo abeliano
  + vale propiedad distributiva de $dot$ respecto $+$
] <cuerpo_1>

#def[
  Si $(K,+,dot)$ es un *cuerpo* sí:
  + $(K,+,dot)$ es anillo conmutativo
  + $exists.not 0^(-1): 0 dot 0^(-1) = 1$
] <cuerpo_2>

#observacion[
  @cuerpo_1 $equiv$ @cuerpo_2. *Desafío*: demostrarlo.
]

En la página 15 de #prose(<jeronimo2008algebra>) hay una demostración de que $QQ[sqrt(2)]$ es un cuerpo. Es un buen ejercicio para desglozar y tenerlo separadito. Sobre todo porque me va a dar pensamiento lateral.

#cuerpo_es_domint<cedom>

#demo([de @cedom])[
  
  Queremos ver que $a dot b = 0 => a = 0 or b = 0$

  Si $a = 0$, vale.

  Si $b = 0$, vale.

  Si $a != 0$ sabemos que $exists a^(-1) in K : a dot a^(-1) = 1$. Luego, tenemos que
  $
    a^(-1)(a dot b) &= a^(-1)dot 0\
    1 dot b &=  0\
    b &=  0\
  $

  Ídem anterior, si $b != 0 => a = 0$.

  Luego, $(K,+,dot)$ es un dominio de integridad.
]

#def[
  Sean $A$ y $B$ dos conjuntos. Definimos una _acción_ de $A$ en $B$ cómo $dot : A xx B -> B$
]

== Espacios Vectoriales
#def[
  Sea $(K,+,dot)$ un cuerpo. Sea $V != emptyset$. Sea $+$ una operación y $dot$ una acción de $K$ en $V$. Es decir $+: V xx V -> V$ y $dot: K xx V -> V$

  Decimos que $(V,+,dot)$ es un $K$-espacio vectorial sí:
  + $(V,+)$ es un grupo abeliano
  + $dot$ satisface $forall ga,gb in K and forall v,w in V$:
    + $ga(v+w)=ga v + ga w$
    + $(ga + gb)v =ga v + gb v$
    + $1v =v$
    + $(ga gb)v = ga (gb v)$
]

#prop_evec <prop-ev>


#demo[de @prop-ev][
  + $0 dot v = (0+0)dot v = 0 dot v + 0 dot v$
    
    Sea $w = - 0 dot v$ 

    $0 = 0 dot v +  w = 0dot v + 0 dot v + w = 0 dot v$
    
    Es decir $0 = 0 dot v$, tal cómo queríamos ver $square$
  + Veamos que\
    $v + (-1)v = 1v + (-1)v = (1-1)v = 0 v = 0$

    Luego, cumple la definición de inverso de $+$. Por lo tanto $(-1)v = -v$
]

#bibliography("bilbliografia.bib")



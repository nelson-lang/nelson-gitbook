#import "nelson_help.typ": *

= realmax <double:realmax>

Plus grand nombre flottant positif.

== Syntaxe

- #raw("R = realmax()");
- #raw("R = realmax('double')");
- #raw("R = realmax('single')");
- #raw("R = realmax('like', p)");

== Argument d'entrée

/ p: un tableau dont la classe, la complexité et le caractère creux sont repris par le résultat.

== Argument de sortie

/ R: un double ou single.

== Description

#strong[realmax]; renvoie le plus grand nombre flottant positif.

 #strong[realmax('like', p)]; renvoie la valeur pour la classe de #strong[p]; ; un #strong[p]; complexe ou creux donne un résultat complexe ou creux.


== Exemple

``````matlab
realmax
realmax('double')
realmax('single')
``````


== Voir aussi

#nlink(<integer:intmax>)[intmax];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], [forme 'like' ajoutée.],
)

// Auteur: Allan CORNET

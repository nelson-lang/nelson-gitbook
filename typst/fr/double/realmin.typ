#import "nelson_help.typ": *

= realmin <double:realmin>

Plus petit nombre flottant positif.

== Syntaxe

- #raw("R = realmin()");
- #raw("R = realmin('double')");
- #raw("R = realmin('single')");
- #raw("R = realmin('like', p)");

== Argument d'entrée

/ p: un tableau dont la classe, la complexité et le caractère creux sont repris par le résultat.

== Argument de sortie

/ R: un double ou single.

== Description

#strong[realmin]; renvoie le plus petit nombre flottant positif.

 #strong[realmin('like', p)]; renvoie la valeur pour la classe de #strong[p]; ; un #strong[p]; complexe ou creux donne un résultat complexe ou creux.


== Exemple

``````matlab
realmin
realmin('double')
realmin('single')
``````


== Voir aussi

#nlink(<double:realmax>)[realmax];, #nlink(<integer:intmin>)[intmin];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.10.0], [version initiale],
  [2.0.0], [forme 'like' ajoutée.],
)

// Auteur: Allan CORNET

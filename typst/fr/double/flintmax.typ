#import "nelson_help.typ": *

= flintmax <double:flintmax>

Plus grand entier consécutif représentable en virgule flottante.

== Syntaxe

- #raw("R = flintmax()");
- #raw("R = flintmax('double')");
- #raw("R = flintmax('single')");
- #raw("R = flintmax('like', V)");

== Argument d'entrée

/ V: un tableau dont la classe, la complexité et le caractère creux sont repris par le résultat.

== Argument de sortie

/ R: un double ou single.

== Description

#strong[flintmax]; renvoie le plus grand entier consécutif représentable au format virgule flottante.

 #strong[flintmax('like', V)]; renvoie la valeur pour la classe de #strong[V]; ; un #strong[V]; complexe ou creux donne un résultat complexe ou creux.


== Exemple

``````matlab
flintmax
flintmax('double')
flintmax('like', pi)
flintmax('single')
``````


== Voir aussi

#nlink(<integer:intmax>)[intmax];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], ['like' conserve la complexité et le caractère creux du prototype.],
)

// Auteur: Allan CORNET

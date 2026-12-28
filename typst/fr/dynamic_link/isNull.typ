#import "nelson_help.typ": *

= isNull <dynamic_link:isNull>

Déterminer si un pointeur de bibliothèque est nul.

== Syntaxe

- #raw("tf = isNull(ptr)");

== Argument d'entrée

/ ptr: handle libpointer ou objet qui implémente le test de pointeur nul.

== Argument de sortie

/ tf: valeur logique : true lorsque l'adresse du pointeur est nulle.

== Description

isNull renvoie une valeur logique indiquant si un objet pointeur de lien dynamique représente une adresse nulle.

 La fonction est destinée aux objets pointeurs renvoyés par le module dynamic link.


== Fonction(s) utilisée(s)

libpointer

== Exemple

Créer un pointeur nul et le tester.

``````matlab
p = libpointer();
tf = isNull(p)
``````


== Voir aussi

#nlink(<dynamic_link:libpointer>)[libpointer];, #nlink(<dynamic_link:dlopen>)[dlopen];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

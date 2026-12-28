#import "nelson_help.typ": *

= py <python_engine:py>

Proxy d'espace de noms Python.

== Syntaxe

- #raw("p = py()");
- #raw("p.module.function(...)");

== Argument de sortie

/ p: objet proxy d'espace de noms Python.
/ pyValue: objet Python renvoyé par la fonction appelée.

== Description

py renvoie un objet proxy utilisé pour accéder aux fonctions intégrées et aux modules Python depuis Nelson.

 Utilisez l'accès par attribut sur l'objet renvoyé pour importer des modules ou appeler des fonctions Python.


== Fonction(s) utilisée(s)

pyenv

== Exemple

Appeler une fonction intégrée Python via le proxy d'espace de noms.

``````matlab
p = py();
pyValue = p.int(42)
``````


== Voir aussi

#nlink(<python_engine:pyenv>)[pyenv];, #nlink(<python_engine:pyrun>)[pyrun];, #nlink(<python_engine:pyrunfile>)[pyrunfile];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

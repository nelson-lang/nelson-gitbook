#import "nelson_help.typ": *

= lookup <handle:lookup>

Rechercher des valeurs dans un objet.

== Syntaxe

- #raw("value = lookup(obj, ...)");
- #raw("[value, found] = lookup(obj, ...)");

== Argument d'entrée

/ obj: objet qui implémente la recherche de valeur par clé.
/ key: clé à rechercher.

== Argument de sortie

/ value: valeur associée à la clé.
/ found: valeur logique indiquant si la recherche a réussi, lorsque l'implémentation de l'objet la renvoie.

== Description

lookup delegue la recherche de valeur au type de l'objet passe en premier argument.

 Si le premier argument n'implémente pas la recherche, Nelson signale que la fonction n'est pas implémentée pour ce type.


== Fonction(s) utilisée(s)

dictionary

== Exemple

Rechercher une valeur dans un dictionnaire via la fonction générique.

``````matlab
d = dictionary(["one" "two"], [1 2]);
value = lookup(d, "two")
``````


== Voir aussi

#nlink(<dictionary:dictionary>)[dictionary];, #nlink(<handle:isKey>)[isKey];, #nlink(<handle:insert>)[insert];, #nlink(<handle:remove>)[remove];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

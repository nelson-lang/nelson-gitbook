#import "nelson_help.typ": *

= insert <handle:insert>

Insérer des entrées dans un objet prenant en charge l'insertion par clé.

== Syntaxe

- #raw("insert(obj, ...)");
- #raw("obj = insert(obj, ...)");

== Argument d'entrée

/ obj: objet qui implémente l'insertion par clé.
/ key: clé ou tableau de clés a insérer.
/ value: valeur ou tableau de valeurs associées aux clés.

== Argument de sortie

/ obj: objet mis à jour lorsque l'implémentation concrete en renvoie un.

== Description

insert delegue l'insertion au type de l'objet passe en premier argument.

 Si le premier argument n'implémente pas l'insertion, Nelson signale que la fonction n'est pas implémentée pour ce type.


== Fonction(s) utilisée(s)

dictionary

== Exemple

Insérer une valeur dans un dictionnaire via la fonction générique.

``````matlab
d = dictionary(["one" "two"], [1 2]);
d = insert(d, "three", 3)
``````


== Voir aussi

#nlink(<dictionary:dictionary>)[dictionary];, #nlink(<handle:lookup>)[lookup];, #nlink(<handle:isKey>)[isKey];, #nlink(<handle:remove>)[remove];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

#import "nelson_help.typ": *

= remove <handle:remove>

Supprimer des entrées d'un objet.

== Syntaxe

- #raw("remove(obj, ...)");
- #raw("obj = remove(obj, ...)");

== Argument d'entrée

/ obj: objet qui implémente la suppression par clé.
/ key: clé ou clés à supprimer.

== Argument de sortie

/ obj: objet mis à jour lorsque l'implémentation concrete en renvoie un.

== Description

remove delegue la suppression au type de l'objet passe en premier argument.

 Si le premier argument n'implémente pas la suppression, Nelson signale que la fonction n'est pas implémentée pour ce type.


== Fonction(s) utilisée(s)

dictionary

== Exemple

Supprimer une entrée d'un dictionnaire via la fonction générique.

``````matlab
d = dictionary(["one" "two"], [1 2]);
d = remove(d, "one")
``````


== Voir aussi

#nlink(<dictionary:dictionary>)[dictionary];, #nlink(<handle:lookup>)[lookup];, #nlink(<handle:isKey>)[isKey];, #nlink(<handle:insert>)[insert];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

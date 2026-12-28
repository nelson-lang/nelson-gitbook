#import "nelson_help.typ": *

= set <handle:set>

Définit la valeur d'une propriété d'un objet handle.

== Syntaxe

- #raw("R = set(h, property_name, value)");
- #raw("set(h, s)");
- #raw("set(h, names, values)");

== Argument d'entrée

/ h: un objet handle.
/ property\_name: une chaîne : nom de la propriété.
/ value: une variable.
/ s: une structure : les noms de champs sont des noms de propriétés, les valeurs des champs sont les valeurs.
/ names: un tableau de cellules de N noms de propriétés (vecteurs de caractères ou chaînes scalaires).
/ values: un tableau de cellules 1xN de valeurs pour tous les objets, ou MxN avec la ligne k pour le k-ième des M objets graphiques.

== Argument de sortie

/ R: propriétés modifiables par l'utilisateur et valeurs possibles pour l'objet identifié par h.

== Description

Cette routine peut être utilisée pour modifier la valeur d'une propriété spécifiée d'un objet handle.

 Pour les objets graphiques, set(h, s) affecte chaque champ de la structure s comme propriété. Avec un tableau de structures, chaque élément est appliqué tour à tour.

 set(h, names, values) affecte les propriétés listées dans le tableau de cellules names avec les valeurs correspondantes.

 Les propriétés sont appliquées dans l'ordre donné : Position donnée avant Units est convertie dans les nouvelles unités.

 Les formes structure, cellules et nom\/valeur peuvent être combinées dans un même appel.


== Voir aussi

#nlink(<qml_engine:QObject_set>)[QObject\_set (set)];, #nlink(<handle:get>)[get];, #nlink(<handle:invoke>)[invoke];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], [set(h, s) et set(h, names, values) pour les objets graphiques.],
)

// Auteur: Allan CORNET

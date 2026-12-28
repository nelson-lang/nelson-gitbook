#import "nelson_help.typ": *

= what <functions_manager:what>

Obtient la liste des fonctions intégrées et macros de Nelson.

== Syntaxe

- #raw("list_builtin = what()");
- #raw("[list_builtin, list_macro] = what()");
- #raw("list_builtin = what(module_name)");
- #raw("[list_builtin, list_macro] = what(module_name)");

== Argument d'entrée

/ module\_name: une chaîne de caractères : un nom de module existant. Restreint le résultat aux fonctions intégrées et macros de ce module.

== Argument de sortie

/ list\_builtin: une cellule de chaînes
/ list\_macro: une cellule de chaînes

== Description

#strong[what]; retourne la liste de toutes les fonctions intégrées et macros disponibles dans la session Nelson actuelle.

 Avec un argument #strong[module\_name];, #strong[what]; ne retourne que les fonctions intégrées et macros appartenant à ce module. Un nom de module inconnu génère une erreur.


== Exemple

``````matlab
l = what()
[l, m] = what()
[l, m] = what('functions_manager')
``````


== Voir aussi

#nlink(<functions_manager:which>)[which];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
)

// Auteur: Allan CORNET

#import "nelson_help.typ": *

= assert\_istrue <assert_functions:assert_istrue>

Nom historique de asserts.istrue.

== Syntaxe

- #raw("assert_istrue(condition)");
- #raw("assert_istrue(condition, message)");
- #raw("[res, msg] = assert_istrue(condition)");
- #raw("[res, msg] = assert_istrue(condition, message)");

== Argument d'entrée

/ condition: Scalaire ou tableau logique à tester. Chaque entrée doit être true.
/ message: Message d'échec personnalisé optionnel.

== Argument de sortie

/ res: true si l'assertion réussit, false sinon.
/ msg: Message d'échec de l'assertion, vide en cas de succès.

== Description

#strong[assert\_istrue]; est conservée pour compatibilité.

 Pour la documentation complète, utiliser #nlink(<assert_functions:asserts.istrue>)[asserts.istrue];.


== Exemples

Appel historique

``````matlab
assert_istrue(3 == 3);
``````

Appel canonique

``````matlab
asserts.istrue(true);
``````


== Voir aussi

#nlink(<assert_functions:asserts.istrue>)[asserts.istrue];, #nlink(<assert_functions:assert>)[assert];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], [documentée comme nom historique de asserts.istrue],
)

// Auteur: Allan CORNET

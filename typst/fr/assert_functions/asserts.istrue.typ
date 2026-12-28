#import "nelson_help.typ": *

= asserts.istrue <assert_functions:asserts.istrue>

Vérifie qu'une condition logique est vraie.

== Syntaxe

- #raw("asserts.istrue(condition)");
- #raw("asserts.istrue(condition, message)");
- #raw("[res, msg] = asserts.istrue(condition)");
- #raw("[res, msg] = asserts.istrue(condition, message)");

== Argument d'entrée

/ condition: Scalaire ou tableau logique à tester. Chaque entrée doit être true.
/ message: Message d'échec personnalisé optionnel.

== Argument de sortie

/ res: true si l'assertion réussit, false sinon.
/ msg: message d'échec de l'assertion, vide en cas de succès.

== Description

Forme méthode de assert\_istrue.

 Sans sortie, un échec lève une erreur. Avec sorties, la fonction retourne false et le message d'échec.


== Exemples

Passing condition

``````matlab
asserts.istrue(3 > 2);
``````

Capture a failure

``````matlab
[res, msg] = asserts.istrue(false, 'condition failed');
``````


== Voir aussi

#nlink(<assert_functions:assert>)[assert];, #nlink(<assert_functions:asserts.isfalse>)[asserts.isfalse];, #nlink(<assert_functions:asserts.fail>)[asserts.fail];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

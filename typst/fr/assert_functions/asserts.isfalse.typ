#import "nelson_help.typ": *

= asserts.isfalse <assert_functions:asserts.isfalse>

Vérifie qu'une condition logique est fausse.

== Syntaxe

- #raw("asserts.isfalse(condition)");
- #raw("asserts.isfalse(condition, message)");
- #raw("[res, msg] = asserts.isfalse(condition)");
- #raw("[res, msg] = asserts.isfalse(condition, message)");

== Argument d'entrée

/ condition: Scalaire ou tableau logique à tester. Chaque entrée doit être false.
/ message: Message d'échec personnalisé optionnel.

== Argument de sortie

/ res: true si l'assertion réussit, false sinon.
/ msg: message d'échec de l'assertion, vide en cas de succès.

== Description

Forme méthode de assert\_isfalse.

 Sans sortie, un échec lève une erreur. Avec sorties, la fonction retourne false et le message d'échec.


== Exemples

Passing condition

``````matlab
asserts.isfalse(3 < 2);
``````

Capture a failure

``````matlab
[res, msg] = asserts.isfalse(true, 'condition failed');
``````


== Voir aussi

#nlink(<assert_functions:asserts.istrue>)[asserts.istrue];, #nlink(<assert_functions:asserts.fail>)[asserts.fail];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

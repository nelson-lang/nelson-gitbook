#import "nelson_help.typ": *

= assert <assert_functions:assert>

Vérifie qu'une condition est vraie.

== Syntaxe

- #raw("assert(condition)");
- #raw("assert(condition, message)");
- #raw("assert(condition, message, value)");
- #raw("assert(condition, identifier, message)");
- #raw("assert(condition, identifier, message, value)");
- #raw("[res, msg] = assert(...)");

== Argument d'entrée

/ condition: Scalaire ou tableau logique ou numérique réel à tester. Chaque entrée doit être non nulle.
/ message: Message d'échec personnalisé optionnel. Les remplacements de format sont pris en charge avec les valeurs suivantes.
/ identifier: Identifiant d'erreur optionnel utilise lorsque l'assertion lève une erreur.
/ value: Valeur optionnelle insérée dans le format du message.

== Argument de sortie

/ res: true si l'assertion réussit, false sinon.
/ msg: Message d'échec de l'assertion, vide en cas de succès.

== Description

#strong[assert]; lève une erreur lorsque condition est fausse et qu'aucune sortie n'est demandée.

 Avec sorties, les échecs d'assertion sont retournés dans #strong[res]; et #strong[msg]; au lieu d'être levés.

 Utiliser le package #strong[asserts]; pour les helpers d'assertion qualifiés, par exemple #strong[asserts.isequal(...)];.


== Exemples

Condition vraie

``````matlab
assert(5 > 3);
``````

Message personnalisé

``````matlab
[res, msg] = assert(false, 'condition failed');
``````

Message formaté

``````matlab
[res, msg] = assert(false, 'value %.2f', 1.234);
``````

Identifiant d'erreur

``````matlab
[res, msg] = assert(false, 'Nelson:asserts:example', 'condition failed');
``````


== Voir aussi

#nlink(<assert_functions:asserts.istrue>)[asserts.istrue];, #nlink(<assert_functions:asserts.isfalse>)[asserts.isfalse];, #nlink(<assert_functions:asserts.isequal>)[asserts.isequal];, #nlink(<assert_functions:asserts.isapprox>)[asserts.isapprox];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], [ajout des messages formatés, des identifiants d'erreur et du mode avec sorties],
)

// Auteur: Allan CORNET

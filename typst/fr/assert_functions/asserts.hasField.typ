#import "nelson_help.typ": *

= asserts.hasField <assert_functions:asserts.hasField>

Vérifie qu'une structure possède un champ.

== Syntaxe

- #raw("asserts.hasField(s, fieldName)");
- #raw("[res, msg] = asserts.hasField(s, fieldName)");

== Argument d'entrée

/ s: Valeur structure.
/ fieldName: Nom de champ attendu sous forme de vecteur de caractères ou scalaire string.

== Argument de sortie

/ res: true si l'assertion réussit, false sinon.
/ msg: message d'échec de l'assertion, vide en cas de succès.

== Description

L'assertion réussit lorsque s contient fieldName.

 Les entrées non structure invalides levent immédiatement une erreur d'argument.


== Exemples

Existing field

``````matlab
S = struct('a', 1); asserts.hasField(S, 'a');
``````

Capture a missing field

``````matlab
S = struct('a', 1); [res, msg] = asserts.hasField(S, 'b');
``````


== Voir aussi

#nlink(<assert_functions:asserts.hasFields>)[asserts.hasFields];, #nlink(<assert_functions:asserts.fields>)[asserts.fields];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

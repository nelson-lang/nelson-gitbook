#import "nelson_help.typ": *

= asserts.endsWith <assert_functions:asserts.endsWith>

Vérifie qu'un texte se termine par un suffixe.

== Syntaxe

- #raw("asserts.endsWith(text, suffix)");
- #raw("[res, msg] = asserts.endsWith(text, suffix)");

== Argument d'entrée

/ text: Vecteur de caractères ou scalaire string à tester.
/ suffix: Suffixe attendu.

== Argument de sortie

/ res: true si l'assertion réussit, false sinon.
/ msg: message d'échec de l'assertion, vide en cas de succès.

== Description

L'assertion réussit lorsque text se termine par suffix.

 Avec sorties, un suffixe manquant est retourné comme échec d'assertion.


== Exemples

Expected suffix

``````matlab
asserts.endsWith('Nelson language', 'language');
``````

Capture a suffix failure

``````matlab
[res, msg] = asserts.endsWith('Nelson language', 'Nelson');
``````


== Voir aussi

#nlink(<assert_functions:asserts.startsWith>)[asserts.startsWith];, #nlink(<assert_functions:asserts.contains>)[asserts.contains];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

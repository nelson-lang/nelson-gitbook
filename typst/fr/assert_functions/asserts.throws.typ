#import "nelson_help.typ": *

= asserts.throws <assert_functions:asserts.throws>

Vérifie qu'une commande génère une erreur contenant le texte attendu.

== Syntaxe

- #raw("asserts.throws(command, expectedSubstring)");
- #raw("asserts.throws(command, expectedSubstring, expectedIdentifier)");
- #raw("[res, msg] = asserts.throws(command, expectedSubstring)");

== Argument d'entrée

/ command: Commande texte évaluée dans le contexte courant.
/ expectedSubstring: Sous-chaîne attendue dans le message d'erreur.
/ expectedIdentifier: Identifiant d'erreur attendu optionnel.

== Argument de sortie

/ res: true si l'assertion réussit, false sinon.
/ msg: message d'échec de l'assertion, vide en cas de succès.

== Description

L'assertion réussit lorsque la commande lève une erreur dont le message contient expectedSubstring.

 Utiliser asserts.checkerror lorsque le message complet doit correspondre.


== Exemples

Expected error substring

``````matlab
asserts.throws('cos', 'Not enough input arguments.');
``````

Capture missing error

``````matlab
[res, msg] = asserts.throws('1 + 1', 'unused');
``````


== Voir aussi

#nlink(<assert_functions:asserts.checkerror>)[asserts.checkerror];, #nlink(<assert_functions:asserts.noError>)[asserts.noError];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

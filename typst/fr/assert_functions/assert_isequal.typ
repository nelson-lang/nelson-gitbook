#import "nelson_help.typ": *

= assert\_isequal <assert_functions:assert_isequal>

Nom historique de asserts.isequal.

== Syntaxe

- #raw("assert_isequal(computed, expected)");
- #raw("assert_isequal(computed, expected, message)");
- #raw("res = assert_isequal(computed, expected)");
- #raw("[res, msg] = assert_isequal(computed, expected)");

== Argument d'entrée

/ computed: Valeur calculée.
/ expected: Valeur attendue.
/ message: Message d'échec personnalisé optionnel.

== Argument de sortie

/ res: true si les valeurs sont égales, false sinon.
/ msg: Message d'échec de l'assertion, vide en cas de succès.

== Description

#strong[assert\_isequal]; est conservée pour compatibilité.

 Pour la documentation complète, utiliser #nlink(<assert_functions:asserts.isequal>)[asserts.isequal];.


== Fonction(s) utilisée(s)

isequaln

== Exemples

Appel historique

``````matlab
assert_isequal([1 2], [1 2]);
``````

Appel canonique

``````matlab
asserts.isequal([1 2], [1 2]);
``````


== Voir aussi

#nlink(<assert_functions:asserts.isequal>)[asserts.isequal];, #nlink(<elementary_functions:7_indexing_dimensions.isequaln>)[isequaln];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], [documentée comme nom historique de asserts.isequal],
)

// Auteur: Allan CORNET

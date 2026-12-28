#import "nelson_help.typ": *

= Fonctions d'assertion

Le module assert\_functions fournit des assertions pour les tests unitaires, les contrats d'exécution et les diagnostics.

 Toutes les assertions partagent le même contrat : sans sortie elles levent une erreur en cas d'échec ; avec sorties elles retournent #strong[\[res, msg\]];.

 L'API canonique utilise des noms d'assertion qualifiés, par exemple #strong[asserts.isequal];, #strong[asserts.warning]; et #strong[asserts.satisfies];.

== Functions

- #nlink(<assert_functions:assert>)[assert]: Vérifie qu'une condition est vraie.
- #nlink(<assert_functions:assert_checkerror>)[assert\_checkerror]: Nom historique de asserts.checkerror.
- #nlink(<assert_functions:assert_isapprox>)[assert\_isapprox]: Nom historique de asserts.isapprox.
- #nlink(<assert_functions:assert_isequal>)[assert\_isequal]: Nom historique de asserts.isequal.
- #nlink(<assert_functions:assert_isfalse>)[assert\_isfalse]: Nom historique de asserts.isfalse.
- #nlink(<assert_functions:assert_istrue>)[assert\_istrue]: Nom historique de asserts.istrue.
- #nlink(<assert_functions:asserts.allfalse>)[asserts.allfalse]: Vérifie que chaque entrée logique vaut false.
- #nlink(<assert_functions:asserts.alltrue>)[asserts.alltrue]: Vérifie que chaque entrée logique vaut true.
- #nlink(<assert_functions:asserts.checkerror>)[asserts.checkerror]: Vérifie qu'une commande lève une erreur attendue.
- #nlink(<assert_functions:asserts.class>)[asserts.class]: Vérifie qu'une valeur a la classe attendue.
- #nlink(<assert_functions:asserts.columnVector>)[asserts.columnVector]: Vérifie qu'une valeur est un vecteur colonne.
- #nlink(<assert_functions:asserts.columns>)[asserts.columns]: Vérifie le nombre de colonnes.
- #nlink(<assert_functions:asserts.contains>)[asserts.contains]: Vérifie qu'un texte contient un motif.
- #nlink(<assert_functions:asserts.containsAll>)[asserts.containsAll]: Vérifie qu'un texte contient tous les motifs attendus.
- #nlink(<assert_functions:asserts.containsAny>)[asserts.containsAny]: Vérifie qu'un texte contient au moins un motif attendu.
- #nlink(<assert_functions:asserts.diff>)[asserts.diff]: Retourne les diagnostics d'égalité sans lever d'erreur.
- #nlink(<assert_functions:asserts.empty>)[asserts.empty]: Vérifie qu'une valeur est vide.
- #nlink(<assert_functions:asserts.endsWith>)[asserts.endsWith]: Vérifie qu'un texte se termine par un suffixe.
- #nlink(<assert_functions:asserts.fail>)[asserts.fail]: Force un échec d'assertion.
- #nlink(<assert_functions:asserts.fields>)[asserts.fields]: Vérifie l'ensemble exact des champs d'une structure.
- #nlink(<assert_functions:asserts.finite>)[asserts.finite]: Vérifie que chaque entrée numérique est finie.
- #nlink(<assert_functions:asserts.greaterOrEqual>)[asserts.greaterOrEqual]: Vérifie que chaque valeur est supérieure ou égale à une limite.
- #nlink(<assert_functions:asserts.greaterThan>)[asserts.greaterThan]: Vérifie que chaque valeur est strictement supérieure à une limite.
- #nlink(<assert_functions:asserts.hasField>)[asserts.hasField]: Vérifie qu'une structure possède un champ.
- #nlink(<assert_functions:asserts.hasFields>)[asserts.hasFields]: Vérifie qu'une structure possède tous les champs attendus.
- #nlink(<assert_functions:asserts.inRange>)[asserts.inRange]: Vérifie que chaque valeur est dans un intervalle inclusif.
- #nlink(<assert_functions:asserts.isapprox>)[asserts.isapprox]: Vérifie que les valeurs numériques calculée et attendue sont approximativement égales.
- #nlink(<assert_functions:asserts.isequal>)[asserts.isequal]: Vérifie que les valeurs calculée et attendue sont égales.
- #nlink(<assert_functions:asserts.isfalse>)[asserts.isfalse]: Vérifie qu'une condition logique est fausse.
- #nlink(<assert_functions:asserts.istrue>)[asserts.istrue]: Vérifie qu'une condition logique est vraie.
- #nlink(<assert_functions:asserts.length>)[asserts.length]: Vérifie la longueur d'une valeur.
- #nlink(<assert_functions:asserts.lessOrEqual>)[asserts.lessOrEqual]: Vérifie que chaque valeur est inférieure ou égale à une limite.
- #nlink(<assert_functions:asserts.lessThan>)[asserts.lessThan]: Vérifie que chaque valeur est strictement inférieure à une limite.
- #nlink(<assert_functions:asserts.match>)[asserts.match]: Vérifie qu'un texte correspond à une expression régulière.
- #nlink(<assert_functions:asserts.matchesAll>)[asserts.matchesAll]: Vérifie qu'un texte correspond à toutes les expressions régulières.
- #nlink(<assert_functions:asserts.matchesAny>)[asserts.matchesAny]: Vérifie qu'un texte correspond à au moins une expression régulière.
- #nlink(<assert_functions:asserts.matrix>)[asserts.matrix]: Vérifie qu'une valeur est bidimensionnelle.
- #nlink(<assert_functions:asserts.ndims>)[asserts.ndims]: Vérifie le nombre de dimensions.
- #nlink(<assert_functions:asserts.noError>)[asserts.noError]: Vérifie qu'une commande se termine sans erreur.
- #nlink(<assert_functions:asserts.nonNan>)[asserts.nonNan]: Vérifie qu'aucune entrée numérique ne vaut NaN.
- #nlink(<assert_functions:asserts.notApprox>)[asserts.notApprox]: Vérifie que deux valeurs numériques ne sont pas approximativement égales.
- #nlink(<assert_functions:asserts.notEqual>)[asserts.notEqual]: Vérifie que deux valeurs ne sont pas égales.
- #nlink(<assert_functions:asserts.notempty>)[asserts.notempty]: Vérifie qu'une valeur n'est pas vide.
- #nlink(<assert_functions:asserts.numel>)[asserts.numel]: Vérifie le nombre d'éléments d'une valeur.
- #nlink(<assert_functions:asserts.real>)[asserts.real]: Vérifie qu'une valeur est réelle.
- #nlink(<assert_functions:asserts.rowVector>)[asserts.rowVector]: Vérifie qu'une valeur est un vecteur ligne.
- #nlink(<assert_functions:asserts.rows>)[asserts.rows]: Vérifie le nombre de lignes.
- #nlink(<assert_functions:asserts.sameSize>)[asserts.sameSize]: Vérifie que deux valeurs ont la même taille.
- #nlink(<assert_functions:asserts.satisfies>)[asserts.satisfies]: Vérifie une valeur avec un prédicat personnalisé.
- #nlink(<assert_functions:asserts.scalar>)[asserts.scalar]: Vérifie qu'une valeur est scalaire.
- #nlink(<assert_functions:asserts.size>)[asserts.size]: Vérifie qu'une valeur a les dimensions attendues.
- #nlink(<assert_functions:asserts.squareMatrix>)[asserts.squareMatrix]: Vérifie qu'une valeur est une matrice carrée.
- #nlink(<assert_functions:asserts.startsWith>)[asserts.startsWith]: Vérifie qu'un texte commence par un préfixe.
- #nlink(<assert_functions:asserts.throws>)[asserts.throws]: Vérifie qu'une commande génère une erreur contenant le texte attendu.
- #nlink(<assert_functions:asserts.type>)[asserts.type]: Vérifie qu'une valeur a l'une des classes attendues.
- #nlink(<assert_functions:asserts.vector>)[asserts.vector]: Vérifie qu'une valeur est un vecteur.
- #nlink(<assert_functions:asserts.warning>)[asserts.warning]: Vérifie qu'une commande émet l'avertissement attendu.
- #nlink(<assert_functions:asserts.warningFree>)[asserts.warningFree]: Vérifie qu'une commande se termine sans avertissement.


#nested[
#pagebreak(weak: true)
#include "assert.typ"
#pagebreak(weak: true)
#include "assert_checkerror.typ"
#pagebreak(weak: true)
#include "assert_isapprox.typ"
#pagebreak(weak: true)
#include "assert_isequal.typ"
#pagebreak(weak: true)
#include "assert_isfalse.typ"
#pagebreak(weak: true)
#include "assert_istrue.typ"
#pagebreak(weak: true)
#include "asserts.allfalse.typ"
#pagebreak(weak: true)
#include "asserts.alltrue.typ"
#pagebreak(weak: true)
#include "asserts.checkerror.typ"
#pagebreak(weak: true)
#include "asserts.class.typ"
#pagebreak(weak: true)
#include "asserts.columnVector.typ"
#pagebreak(weak: true)
#include "asserts.columns.typ"
#pagebreak(weak: true)
#include "asserts.contains.typ"
#pagebreak(weak: true)
#include "asserts.containsAll.typ"
#pagebreak(weak: true)
#include "asserts.containsAny.typ"
#pagebreak(weak: true)
#include "asserts.diff.typ"
#pagebreak(weak: true)
#include "asserts.empty.typ"
#pagebreak(weak: true)
#include "asserts.endsWith.typ"
#pagebreak(weak: true)
#include "asserts.fail.typ"
#pagebreak(weak: true)
#include "asserts.fields.typ"
#pagebreak(weak: true)
#include "asserts.finite.typ"
#pagebreak(weak: true)
#include "asserts.greaterOrEqual.typ"
#pagebreak(weak: true)
#include "asserts.greaterThan.typ"
#pagebreak(weak: true)
#include "asserts.hasField.typ"
#pagebreak(weak: true)
#include "asserts.hasFields.typ"
#pagebreak(weak: true)
#include "asserts.inRange.typ"
#pagebreak(weak: true)
#include "asserts.isapprox.typ"
#pagebreak(weak: true)
#include "asserts.isequal.typ"
#pagebreak(weak: true)
#include "asserts.isfalse.typ"
#pagebreak(weak: true)
#include "asserts.istrue.typ"
#pagebreak(weak: true)
#include "asserts.length.typ"
#pagebreak(weak: true)
#include "asserts.lessOrEqual.typ"
#pagebreak(weak: true)
#include "asserts.lessThan.typ"
#pagebreak(weak: true)
#include "asserts.match.typ"
#pagebreak(weak: true)
#include "asserts.matchesAll.typ"
#pagebreak(weak: true)
#include "asserts.matchesAny.typ"
#pagebreak(weak: true)
#include "asserts.matrix.typ"
#pagebreak(weak: true)
#include "asserts.ndims.typ"
#pagebreak(weak: true)
#include "asserts.noError.typ"
#pagebreak(weak: true)
#include "asserts.nonNan.typ"
#pagebreak(weak: true)
#include "asserts.notApprox.typ"
#pagebreak(weak: true)
#include "asserts.notEqual.typ"
#pagebreak(weak: true)
#include "asserts.notempty.typ"
#pagebreak(weak: true)
#include "asserts.numel.typ"
#pagebreak(weak: true)
#include "asserts.real.typ"
#pagebreak(weak: true)
#include "asserts.rowVector.typ"
#pagebreak(weak: true)
#include "asserts.rows.typ"
#pagebreak(weak: true)
#include "asserts.sameSize.typ"
#pagebreak(weak: true)
#include "asserts.satisfies.typ"
#pagebreak(weak: true)
#include "asserts.scalar.typ"
#pagebreak(weak: true)
#include "asserts.size.typ"
#pagebreak(weak: true)
#include "asserts.squareMatrix.typ"
#pagebreak(weak: true)
#include "asserts.startsWith.typ"
#pagebreak(weak: true)
#include "asserts.throws.typ"
#pagebreak(weak: true)
#include "asserts.type.typ"
#pagebreak(weak: true)
#include "asserts.vector.typ"
#pagebreak(weak: true)
#include "asserts.warning.typ"
#pagebreak(weak: true)
#include "asserts.warningFree.typ"
]

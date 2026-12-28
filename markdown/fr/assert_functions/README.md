# Fonctions d'assertion


    
Le module assert_functions fournit des assertions pour les tests unitaires, les contrats d'exécution et les diagnostics.

    
Toutes les assertions partagent le même contrat : sans sortie elles levent une erreur en cas d'échec ; avec sorties elles retournent **[res, msg]**.

    
L'API canonique utilise des noms d'assertion qualifiés, par exemple **asserts.isequal**, **asserts.warning** et **asserts.satisfies**.

  

## Functions

- [assert](assert.md) - Vérifie qu'une condition est vraie.
- [assert_checkerror](assert_checkerror.md) - Nom historique de asserts.checkerror.
- [assert_isapprox](assert_isapprox.md) - Nom historique de asserts.isapprox.
- [assert_isequal](assert_isequal.md) - Nom historique de asserts.isequal.
- [assert_isfalse](assert_isfalse.md) - Nom historique de asserts.isfalse.
- [assert_istrue](assert_istrue.md) - Nom historique de asserts.istrue.
- [asserts.allfalse](asserts.allfalse.md) - Vérifie que chaque entrée logique vaut false.
- [asserts.alltrue](asserts.alltrue.md) - Vérifie que chaque entrée logique vaut true.
- [asserts.checkerror](asserts.checkerror.md) - Vérifie qu'une commande lève une erreur attendue.
- [asserts.class](asserts.class.md) - Vérifie qu'une valeur a la classe attendue.
- [asserts.columnVector](asserts.columnVector.md) - Vérifie qu'une valeur est un vecteur colonne.
- [asserts.columns](asserts.columns.md) - Vérifie le nombre de colonnes.
- [asserts.contains](asserts.contains.md) - Vérifie qu'un texte contient un motif.
- [asserts.containsAll](asserts.containsAll.md) - Vérifie qu'un texte contient tous les motifs attendus.
- [asserts.containsAny](asserts.containsAny.md) - Vérifie qu'un texte contient au moins un motif attendu.
- [asserts.diff](asserts.diff.md) - Retourne les diagnostics d'égalité sans lever d'erreur.
- [asserts.empty](asserts.empty.md) - Vérifie qu'une valeur est vide.
- [asserts.endsWith](asserts.endsWith.md) - Vérifie qu'un texte se termine par un suffixe.
- [asserts.fail](asserts.fail.md) - Force un échec d'assertion.
- [asserts.fields](asserts.fields.md) - Vérifie l'ensemble exact des champs d'une structure.
- [asserts.finite](asserts.finite.md) - Vérifie que chaque entrée numérique est finie.
- [asserts.greaterOrEqual](asserts.greaterOrEqual.md) - Vérifie que chaque valeur est supérieure ou égale à une limite.
- [asserts.greaterThan](asserts.greaterThan.md) - Vérifie que chaque valeur est strictement supérieure à une limite.
- [asserts.hasField](asserts.hasField.md) - Vérifie qu'une structure possède un champ.
- [asserts.hasFields](asserts.hasFields.md) - Vérifie qu'une structure possède tous les champs attendus.
- [asserts.inRange](asserts.inRange.md) - Vérifie que chaque valeur est dans un intervalle inclusif.
- [asserts.isapprox](asserts.isapprox.md) - Vérifie que les valeurs numériques calculée et attendue sont approximativement égales.
- [asserts.isequal](asserts.isequal.md) - Vérifie que les valeurs calculée et attendue sont égales.
- [asserts.isfalse](asserts.isfalse.md) - Vérifie qu'une condition logique est fausse.
- [asserts.istrue](asserts.istrue.md) - Vérifie qu'une condition logique est vraie.
- [asserts.length](asserts.length.md) - Vérifie la longueur d'une valeur.
- [asserts.lessOrEqual](asserts.lessOrEqual.md) - Vérifie que chaque valeur est inférieure ou égale à une limite.
- [asserts.lessThan](asserts.lessThan.md) - Vérifie que chaque valeur est strictement inférieure à une limite.
- [asserts.match](asserts.match.md) - Vérifie qu'un texte correspond à une expression régulière.
- [asserts.matchesAll](asserts.matchesAll.md) - Vérifie qu'un texte correspond à toutes les expressions régulières.
- [asserts.matchesAny](asserts.matchesAny.md) - Vérifie qu'un texte correspond à au moins une expression régulière.
- [asserts.matrix](asserts.matrix.md) - Vérifie qu'une valeur est bidimensionnelle.
- [asserts.ndims](asserts.ndims.md) - Vérifie le nombre de dimensions.
- [asserts.noError](asserts.noError.md) - Vérifie qu'une commande se termine sans erreur.
- [asserts.nonNan](asserts.nonNan.md) - Vérifie qu'aucune entrée numérique ne vaut NaN.
- [asserts.notApprox](asserts.notApprox.md) - Vérifie que deux valeurs numériques ne sont pas approximativement égales.
- [asserts.notEqual](asserts.notEqual.md) - Vérifie que deux valeurs ne sont pas égales.
- [asserts.notempty](asserts.notempty.md) - Vérifie qu'une valeur n'est pas vide.
- [asserts.numel](asserts.numel.md) - Vérifie le nombre d'éléments d'une valeur.
- [asserts.real](asserts.real.md) - Vérifie qu'une valeur est réelle.
- [asserts.rowVector](asserts.rowVector.md) - Vérifie qu'une valeur est un vecteur ligne.
- [asserts.rows](asserts.rows.md) - Vérifie le nombre de lignes.
- [asserts.sameSize](asserts.sameSize.md) - Vérifie que deux valeurs ont la même taille.
- [asserts.satisfies](asserts.satisfies.md) - Vérifie une valeur avec un prédicat personnalisé.
- [asserts.scalar](asserts.scalar.md) - Vérifie qu'une valeur est scalaire.
- [asserts.size](asserts.size.md) - Vérifie qu'une valeur a les dimensions attendues.
- [asserts.squareMatrix](asserts.squareMatrix.md) - Vérifie qu'une valeur est une matrice carrée.
- [asserts.startsWith](asserts.startsWith.md) - Vérifie qu'un texte commence par un préfixe.
- [asserts.throws](asserts.throws.md) - Vérifie qu'une commande génère une erreur contenant le texte attendu.
- [asserts.type](asserts.type.md) - Vérifie qu'une valeur a l'une des classes attendues.
- [asserts.vector](asserts.vector.md) - Vérifie qu'une valeur est un vecteur.
- [asserts.warning](asserts.warning.md) - Vérifie qu'une commande émet l'avertissement attendu.
- [asserts.warningFree](asserts.warningFree.md) - Vérifie qu'une commande se termine sans avertissement.


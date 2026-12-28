#import "../nelson_help.typ": *

= isapprox <elementary_functions:7_indexing_dimensions.isapprox>

Détermine l'égalité approchée, élément par élément.

== Syntaxe

- #raw("TF = isapprox(A, B)");
- #raw("TF = isapprox(A, B, tol)");
- #raw("TF = isapprox(A, B, 'AbsoluteTolerance', absTol)");
- #raw("TF = isapprox(A, B, 'RelativeTolerance', relTol)");
- #raw("TF = isapprox(A, B, 'AbsoluteTolerance', absTol, 'RelativeTolerance', relTol)");

== Argument d'entrée

/ A, B: tableaux numériques (double, single, entiers, réels ou complexes, pleins ou creux) de tailles compatibles.
/ tol: niveau de tolérance : 'verytight' (par défaut), 'tight', 'loose' ou 'veryloose'.
/ absTol: tolérance absolue : scalaire ou tableau réel fini positif ou nul, de type double ou single.
/ relTol: tolérance relative : scalaire ou tableau réel fini positif ou nul, de type double ou single, inférieur à 1.

== Argument de sortie

/ TF: tableau logique : vrai là où les éléments de A et B sont approximativement égaux.

== Description

#strong[TF \= isapprox(A, B)]; compare À et B élément par élément et retourne un tableau logique dont la taille est donnée par l'expansion implicite de A et B.

 Deux valeurs finies a et b sont approximativement égales si abs(a - b) \<\= max(absTol, relTol \* max(abs(a), abs(b))). Pour des valeurs complexes, abs est le module.

 NaN n'est jamais approximativement égal à quoi que ce soit. Inf et -Inf ne sont égaux qu'à eux-mêmes. Une valeur complexe avec une partie infinie doit être exactement égale.

 Un niveau de tolérance donne la même valeur aux deux tolérances. Si A ou B est single, les valeurs simple précision sont utilisées, sinon les valeurs double précision :

 

- 'verytight' : 1e-15 (double), 5e-7 (single).
- 'tight' : 1e-12 (double), 1e-6 (single).
- 'loose' : 1e-8 (double), 1e-4 (single).
- 'veryloose' : 1e-3 (double), 1e-2 (single). Quand les tolérances sont données par nom, une tolérance non donnée vaut 0. Un niveau de tolérance ne peut pas être combiné avec des tolérances nommées. Les noms et niveaux ne tiennent pas compte de la casse et peuvent être abrégés.

 Les tableaux de tolérances s'étendent comme A et B. Le résultat est creux seulement si A et B sont tous deux creux.

 Les valeurs sont comparées en double précision. Des valeurs int64 et uint64 plus grandes que flintmax en valeur absolue provoquent une erreur.

 Pour vérifier que deux tableaux entiers sont approximativement égaux, utilisez all(isapprox(A, B), 'all'), ou isapproxnorm pour une comparaison fondée sur une norme.


== Exemples

Comparaison élément par élément

``````matlab
TF = isapprox([1 2 NaN Inf], [1 2 + 1e-16 NaN Inf])
TF = isapprox(1, [1 2; 1 1 + 1e-9])
``````

Niveaux de tolérance

``````matlab
isapprox(pi, pi + 1e-10)
isapprox(pi, pi + 1e-10, 'loose')
isapprox(pi, single(pi))
``````

Tolérances nommées

``````matlab
isapprox(1, 1.5, 'AbsoluteTolerance', 0.6)
isapprox(100, 101, 'RelativeTolerance', 0.02)
all(isapprox(magic(3), magic(3) + 1e-6, 'AbsoluteTolerance', 1e-5), 'all')
``````


== Voir aussi

#nlink(<elementary_functions:7_indexing_dimensions.isequaln>)[isequaln];, #nlink(<elementary_functions:7_indexing_dimensions.isequal>)[isequal];, #nlink(<elementary_functions:7_indexing_dimensions.isapproxnorm>)[isapproxnorm];, #nlink(<assert_functions:assert_isapprox>)[assert\_isapprox];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], [résultat élément par élément avec expansion implicite, niveaux de tolérance, AbsoluteTolerance et RelativeTolerance ; l'argument numérique de précision est supprimé.],
)

// Auteur: Allan CORNET

#import "../nelson_help.typ": *

= eigs <linear_algebra:3_eigen_singular_values.eigs>

Valeurs propres et vecteurs propres sélectionnés d'une matrice creuse.

== Syntaxe

- #raw("d = eigs(A)");
- #raw("d = eigs(A, k)");
- #raw("d = eigs(A, k, which)");
- #raw("d = eigs(A, k, sigma)");
- #raw("d = eigs(A, k, sigma, Name, Value)");
- #raw("[V, D] = eigs(...)");
- #raw("[V, D, flag] = eigs(...)");

== Argument d'entrée

/ A: une matrice creuse carrée double, single, double complexe ou single complexe.
/ k: un entier positif strictement inférieur à la dimension de la matrice. La valeur par défaut est 6.
/ which: une chaîne sélectionnant les valeurs propres : 'lm', 'sm', 'lr', 'sr', 'li', 'si', 'la' ou 'sa'.
/ sigma: un scalaire fini. Les valeurs propres les plus proches de sigma sont calculées en mode shift-invert. Les valeurs complexes de sigma sont prises en charge pour les matrices creuses complexes.
/ Name, Value: paires nom-valeur optionnelles, insensibles à la casse : 'StartVector' (vecteur fini non nul de longueur size(A, 1), utilisé comme vecteur résiduel initial d'ARPACK, aléatoire par défaut ; il doit être réel lorsque #strong[A]; est réelle, et un vecteur en simple précision sélectionne la tolérance par défaut de la simple précision), 'Tolerance' (tolérance de convergence d'ARPACK, scalaire réel strictement positif, 1e-14 par défaut, ou 1e-6 pour les entrées en simple précision), 'MaxIterations' (entier positif, nombre maximal d'itérations de redémarrage d'ARPACK, 300 par défaut) et 'SubspaceDimension' (nombre de vecteurs de la base de Lanczos\/Arnoldi, max(2\*k, 20) par défaut, limité à la dimension de la matrice ; il doit valoir au moins k + 1 pour les matrices réelles symétriques, k + 2 sinon, et au plus la dimension de la matrice).

== Argument de sortie

/ d: valeurs propres sélectionnées retournées dans un vecteur colonne dense.
/ V: matrice dense dont les colonnes sont les vecteurs propres sélectionnés.
/ D: matrice diagonale dense contenant les valeurs propres sélectionnées.
/ flag: 0 quand toutes les valeurs propres demandées ont convergé, 1 sinon.

== Description

#strong[eigs]; calcule une partie des valeurs propres et, optionnellement, les vecteurs propres correspondants d'une matrice creuse flottante carrée.

 Pour une matrice #strong[A];, les paires propres retournées vérifient :

 #latex("A\\mathbf{v} = \\lambda\\mathbf{v}"); #strong[eigs(A, k, which)]; sélectionne les valeurs propres par module, partie réelle ou partie imaginaire. Les valeurs 'la' et 'sa' sont acceptées comme alias des plus grandes et plus petites valeurs algébriques sur les matrices réelles symétriques.

 #strong[eigs(A, k, sigma)]; sélectionne les valeurs propres les plus proches du scalaire #strong[sigma];.

 Lorsque ARPACK atteint sa limite d'itérations avant que toutes les valeurs propres demandées aient convergé, #strong[eigs]; renvoie celles qui ont convergé et met les autres (ainsi que leurs vecteurs propres) à NaN. Sans la sortie #strong[flag];, un avertissement #strong[Nelson:eigs:notAllConverged]; indique combien ont convergé.

 Augmenter #strong[MaxIterations]; ou #strong[SubspaceDimension]; aide généralement #strong[eigs]; à converger ; un sous-espace plus grand demande plus de mémoire par itération. Une #strong[Tolerance]; plus grande converge en moins d'itérations mais renvoie des valeurs moins précises. Un #strong[StartVector]; fixé rend les résultats reproductibles, et un vecteur proche des vecteurs propres cherchés accélère la convergence. Les paires nom-valeur peuvent suivre #strong[A];, #strong[k]; ou #strong[sigma];, par exemple #strong[eigs(A, 3, 'SubspaceDimension', 40)];. Ces options ne concernent que le backend ARPACK et sont ignorées par le fallback dense.

 Lorsque le backend optionnel ARPACK n'est pas disponible, #strong[eigs]; utilise un fallback dense pour les petites matrices creuses. Les matrices creuses plus grandes nécessitent toujours ARPACK afin d'éviter une utilisation mémoire excessive.

 Les entrées sparse single et sparse single complexes sont acceptées. Le problème propre sélectionne est calculé par le backend sparse en double précision, puis les sorties denses sont reconverties en single ou single complexe lorsque cela s'applique.


== Exemples

``````matlab
A = sparse([4 1 0; 1 3 0; 0 0 2]);
d = eigs(A, 2)
[V, D] = eigs(A, 2)

``````

``````matlab
A = sparse(diag([1 2 4 8 16]));
d = eigs(A, 2, 3.5)

``````

``````matlab
A = sparse(diag([1 + 1i, 2 - 1i, 4 + 2i]));
d = eigs(A, 2, 2 + 0.5i)

``````

``````matlab
A = sparse(single(diag([1 + 1i, 2 - 1i, 4 + 2i])));
d = eigs(A, 2)

``````

``````matlab
A = sparse(diag(1:1000));
[V, D, flag] = eigs(A, 3, 'MaxIterations', 1);
diag(D)
flag
[V, D, flag] = eigs(A, 3, 'SubspaceDimension', 40, 'MaxIterations', 500);
diag(D)
flag

``````


== Voir aussi

#nlink(<linear_algebra:3_eigen_singular_values.eig>)[eig];, #nlink(<linear_algebra:3_eigen_singular_values.svds>)[svds];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [fallback dense ajouté pour les petites matrices creuses lorsque ARPACK n'est pas disponible.],
  [2.0.0], [entrées sparse single et sparse single complexes prises en charge via le backend sparse en double précision.],
  [2.0.0], [sortie flag ajoutée. Les valeurs propres qui n'ont pas convergé sont renvoyées à NaN avec un avertissement au lieu d'une erreur.],
  [2.0.0], [options nom-valeur 'StartVector', 'Tolerance', 'MaxIterations' et 'SubspaceDimension' ajoutées.],
)

// Auteur: Allan CORNET

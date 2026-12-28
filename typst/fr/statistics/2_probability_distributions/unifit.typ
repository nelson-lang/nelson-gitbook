#import "../nelson_help.typ": *

= unifit <statistics:2_probability_distributions.unifit>

Estimations des paramètres uniformes continus

== Syntaxe

- #raw("[aHat, bHat] = unifit(x)");
- #raw("[aHat, bHat, aCI, bCI] = unifit(x)");
- #raw("[aHat, bHat, aCI, bCI] = unifit(x, alpha)");

== Argument d'entrée

/ x: vecteur ou matrice réel : données échantillon.
/ alpha: scalaire dans \[0, 1\] : niveau de signification. La valeur par défaut est 0.05.

== Argument de sortie

/ aHat: vecteur ligne : estimations des bornes inférieures.
/ bHat: vecteur ligne : estimations des bornes supérieures.
/ aCI: tableau 2 par n : intervalles de confiance pour les bornes inférieures.
/ bCI: tableau 2 par n : intervalles de confiance pour les bornes supérieures.

== Description

#strong[unifit]; renvoie les estimations du maximum de vraisemblance pour les paramètres de bornes uniformes continues.

 Les vecteurs sont traités comme un seul échantillon. Les matrices sont traitées colonne par colonne.


== Exemple

``````matlab
x = [2 5 3 4];
[aHat, bHat, aCI, bCI] = unifit(x);
[aHat2, bHat2] = unifit([1 2; 3 4; 4 9]);
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.uniflike>)[uniflike];, #nlink(<statistics:2_probability_distributions.unifpdf>)[unifpdf];, #nlink(<statistics:2_probability_distributions.unifcdf>)[unifcdf];, #nlink(<statistics:2_probability_distributions.unifinv>)[unifinv];, #nlink(<statistics:2_probability_distributions.unifstat>)[unifstat];, #nlink(<statistics:2_probability_distributions.unifrnd>)[unifrnd];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

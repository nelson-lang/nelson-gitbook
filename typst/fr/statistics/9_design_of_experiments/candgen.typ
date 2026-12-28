#import "../nelson_help.typ": *

= candgen <statistics:9_design_of_experiments.candgen>

Générer un ensemble candidat pour les plans.

== Syntaxe

- #raw("dC = candgen(nfactors)");
- #raw("[dC, C] = candgen(nfactors, modelspec)");

== Description

#strong[candgen]; génère un ensemble candidat factoriel complet à partir des bornes des facteurs et sa matrice de modèle.


== Fonction(s) utilisée(s)

x2fx candexch rowexch cordexch

== Exemples

Générer un ensemble candidat factoriel complet et sa matrice de modèle linéaire.

``````matlab
F = candgen(2)
[F, C] = candgen(2, 'linear')
``````

Utiliser des bornes explicites pour les facteurs.

``````matlab
bounds = [0 1 2; -1 1 1];
[F, C] = candgen(2, 'linear', 'Bounds', bounds);
size(F)
size(C)
``````


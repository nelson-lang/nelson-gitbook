#import "../nelson_help.typ": *

= bootci <statistics:1_descriptive_statistics_visualization.bootci>

Intervalle de confiance bootstrap.

== Syntaxe

- #raw("ci = bootci(nboot, bootfun, d)");
- #raw("ci = bootci(nboot, bootfun, d1, ..., dN)");
- #raw("ci = bootci(nboot, {bootfun, d1, ..., dN}, 'Type', type)");
- #raw("[ci, bootstat] = bootci(...)");

== Argument d'entrée

/ nboot: entier positif indiquant le nombre d'échantillons bootstrap.
/ bootfun: fonction appliquée à chaque échantillon bootstrap.
/ d: vecteur ou matrice numérique ou logique. Les lignes sont tirées avec remise.
/ type: type d'intervalle : 'bca', 'normal', 'percentile' ou 'cper'. Les intervalles studentisés sont réservés a une implémentation future.

== Argument de sortie

/ ci: tableau à deux lignes contenant les bornes inférieures et supérieures.
/ bootstat: statistiques bootstrap, une ligne par échantillon.

== Description

#strong[bootci]; tire des échantillons bootstrap avec le générateur aléatoire de Nelson et calcule des intervalles de confiance pour les statistiques renvoyées par une fonction.


== Fonction(s) utilisée(s)

bootstrp jackknife statset rng

== Exemple

Intervalle de confiance pour la moyenne.

``````matlab
rng('default');
ci = bootci(100, @mean, (1:10)', 'Type', 'percentile')
``````


#import "../nelson_help.typ": *

= bootstrp <statistics:1_descriptive_statistics_visualization.bootstrp>

Échantillonnage bootstrap.

== Syntaxe

- #raw("bootstat = bootstrp(nboot, bootfun, d)");
- #raw("bootstat = bootstrp(nboot, bootfun, d1, ..., dN)");
- #raw("[bootstat, bootsam] = bootstrp(...)");
- #raw("[bootstat, bootsam] = bootstrp(nboot, [], d)");

== Argument d'entrée

/ nboot: entier positif indiquant le nombre d'échantillons bootstrap.
/ bootfun: fonction appliquée à chaque échantillon bootstrap. Utilisez une valeur vide pour retourner seulement les indices.
/ d: vecteur ou matrice numérique ou logique. Les lignes sont tirées avec remise.

== Argument de sortie

/ bootstat: statistiques bootstrap, une ligne par échantillon.
/ bootsam: indices tires, une colonne par échantillon bootstrap.

== Description

#strong[bootstrp]; tire des échantillons bootstrap avec le générateur aléatoire de Nelson et applique une fonction statistique à chaque échantillon.


== Fonction(s) utilisée(s)

bootci jackknife randsample rng

== Exemple

Moyennes bootstrap.

``````matlab
rng('default');
[bootstat, bootsam] = bootstrp(20, @mean, (1:10)')
``````


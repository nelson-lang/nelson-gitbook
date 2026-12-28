#import "nelson_help.typ": *

= detrend <data_analysis:detrend>

Retire une tendance polynomiale.

== Syntaxe

- #raw("y = detrend(x)");
- #raw("y = detrend(x, n)");
- #raw("y = detrend(x, method)");
- #raw("y = detrend(x, n, bp)");

== Argument d'entrée

/ x: un vecteur ou une matrice réelle. Pour une matrice, chaque colonne est traitée indépendamment.
/ n: ordre de la tendance : 0 retire la moyenne, 1 (défaut) retire la droite de meilleur ajustement.
/ method: 'constant' (équivalent à 0) ou 'linear' (équivalent à 1).
/ bp: points de rupture donnés comme indices de lignes, produisant une tendance linéaire par morceaux continue.

== Argument de sortie

/ y: les données privées de la tendance, de même taille et classe que #strong[x];.

== Description

#strong[detrend]; retire une tendance polynomiale de faible degré par un ajustement aux moindres carrés et retourne le résidu.

 Par défaut la fonction retire une tendance linéaire. Avec #strong[n]; égal à 0 (ou la méthode #strong['constant'];) elle retire seulement la moyenne. Les points de rupture produisent une tendance linéaire par morceaux continue aux indices de lignes donnés.

 Une entrée vecteur ligne retourne un vecteur ligne ; une entrée vecteur colonne retourne un vecteur colonne.


== Exemples

``````matlab
t = 0:0.1:2;
x = 3 * t + sin(t);
y = detrend(x)

``````

``````matlab
y = detrend([1 3 2 4 6], 'constant')

``````


== Voir aussi

#nlink(<data_analysis:cumsum>)[cumsum];, #nlink(<statistics:1_descriptive_statistics_visualization.mean>)[mean];, #nlink(<polynomial_functions:polyfit>)[polyfit];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Auteur: Allan CORNET

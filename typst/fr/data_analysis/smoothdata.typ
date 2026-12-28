#import "nelson_help.typ": *

= smoothdata <data_analysis:smoothdata>

Lisse des données bruitées.

== Syntaxe

- #raw("B = smoothdata(A)");
- #raw("B = smoothdata(A, method)");
- #raw("B = smoothdata(A, method, window)");
- #raw("B = smoothdata(A, dim)");
- #raw("B = smoothdata(A, dim, method)");
- #raw("B = smoothdata(A, dim, method, window)");
- #raw("B = smoothdata(__, nanflag)");
- #raw("B = smoothdata(__, Name, Value)");
- #raw("[B, window] = smoothdata(__)");

== Argument d'entrée

/ A: vecteur ou matrice d'entrée : numérique ou logique.
/ method: un vecteur de caractères ou une chaîne : méthode de lissage. Voir la description pour la liste des méthodes supportées.
/ window: un scalaire positif ou un vecteur à deux éléments #strong[\[arriere avant\]]; : longueur de la fenêtre glissante.
/ dim: dimension le long de laquelle opérer : entier positif scalaire.
/ nanflag: un vecteur de caractères ou une chaîne : #strong['omitnan']; (par défaut) ou #strong['includenan'];.
/ Name, Value: paires nom\/valeur : #strong['SamplePoints'];, #strong['SmoothingFactor'];, #strong['Degree'];.

== Argument de sortie

/ B: données lissées.
/ window: longueur de la fenêtre glissante utilisée pour le lissage.

== Description

#strong[smoothdata]; lisse des données bruitées dans un vecteur ou dans les colonnes d'une matrice.

 Par défaut, #strong[smoothdata]; opère le long de la première dimension non singleton avec la méthode #strong['movmean']; et une longueur de fenêtre heuristique choisie à partir des données.

 Les valeurs supportées de #strong[method]; sont :

 #strong['movmean']; : moyenne glissante sur chaque fenêtre (par défaut).

 #strong['movmedian']; : médiane glissante sur chaque fenêtre.

 #strong['gaussian']; : moyenne pondérée glissante avec des poids gaussiens.

 #strong['lowess']; : régression locale avec un polynôme de degré un.

 #strong['loess']; : régression locale avec un polynôme de degré deux.

 #strong['sgolay']; : filtre polynomial de Savitzky-Golay (utiliser #strong['Degree']; pour fixer le degré du polynôme, 2 par défaut).

 Le drapeau #strong['omitnan']; (par défaut) ignore les valeurs #strong[NaN]; dans chaque fenêtre, tandis que #strong['includenan']; les propage.

 #strong['SmoothingFactor']; est un scalaire entre 0 et 1 qui règle la longueur de fenêtre choisie automatiquement ; des valeurs plus grandes lissent davantage.

 #strong['SamplePoints']; est un vecteur de coordonnées d'échantillonnage uniformément espacées ; la fenêtre est alors exprimée dans les unités de ces coordonnées.

 Les méthodes robustes #strong['rlowess']; et #strong['rloess']; ne sont pas encore supportées.


== Exemples

moyenne glissante

``````matlab
A = [1 2 10 4 5];
B = smoothdata(A, 'movmean', 3)
``````

lissage gaussien

``````matlab
A = [1 2 10 4 5];
B = smoothdata(A, 'gaussian', 3)
``````

fenêtre choisie automatiquement

``````matlab
A = [1 2 10 4 5];
[B, window] = smoothdata(A)
``````


== Voir aussi

#nlink(<data_analysis:movmean>)[movmean];, #nlink(<data_analysis:movmedian>)[movmedian];, #nlink(<data_analysis:fillmissing>)[fillmissing];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Auteur: Allan CORNET

#import "../nelson_help.typ": *

= kmeans <statistics:7_clustering_anomaly_detection.kmeans>

Classification k-means.

== Syntaxe

- #raw("idx = kmeans(X, k)");
- #raw("idx = kmeans(X, k, 'Distance', distance)");
- #raw("idx = kmeans(X, k, 'Start', start)");
- #raw("idx = kmeans(X, k, 'Engine', engine)");
- #raw("[idx, C, sumd, D] = kmeans(...)");

== Argument d'entrée

/ X: matrice numérique réelle pleine. Les lignes sont les observations et les colonnes sont les variables.
/ k: entier positif indiquant le nombre de groupes. Utiliser \[\] uniquement lorsque Start est un tableau numérique.
/ distance: nom de distance : 'sqeuclidean', 'squaredeuclidean', 'cityblock', 'cosine', 'corrélation' ou 'hamming'.
/ start: choix des centroïdes initiaux : 'plus', 'sample', 'uniform', 'cluster', une matrice k-par-p ou un tableau k-par-p-par-r.
/ engine: moteur d'affectation pour la distance euclidienne au carre : 'auto' (defaut), 'legacy', 'elkan' ou 'hamerly'. Il s'agit d'un choix de performance uniquement ; tous les moteurs renvoient le meme resultat. 'elkan' et 'hamerly' evitent des calculs de distance aux centroides grace a l'inegalite triangulaire et accelerent les grands jeux de donnees groupees. 'auto' choisit le moteur selon la taille du probleme. Les moteurs autres que 'legacy' s'appliquent uniquement a la distance euclidienne au carre.

== Argument de sortie

/ idx: vecteur colonne double des indices de groupe.
/ C: matrice k-par-p des centroïdes.
/ sumd: vecteur k-par-1 des sommes des distances intra-groupe.
/ D: matrice n-par-k des distances entre chaque observation et chaque centroide.

== Description

#strong[kmeans]; partitionne les observations en k groupes en affectant itérativement chaque observation au centroide le plus proche puis en recalculant les centroïdes.

 Les initialisations aléatoires utilisent le générateur global de Nelson. Utiliser #strong[rng]; avant #strong[kmeans];, ou transmettre #strong[Options]; crée avec #strong[statset]; et un #strong[RandStream]; dans #strong[Streams];, pour obtenir une initialisation reproductible.

 Pour la distance euclidienne au carre, l'etape d'affectation peut utiliser l'un de trois moteurs, choisi par #strong[Engine];. Les moteurs renvoient le meme partitionnement ; ils ne different que par le nombre de distances point vers centroide evaluees a chaque iteration.

 Le moteur legacy calcule la distance de chaque observation a chaque centroide a chaque iteration, pour un cout proportionnel a n\*k\*p, ou n est le nombre d'observations, k le nombre de groupes et p le nombre de variables.

 Les moteurs elkan et hamerly utilisent l'inegalite triangulaire pour eviter les distances qui ne peuvent pas changer une affectation. Pour chaque observation ils conservent une borne superieure sur la distance au centroide affecte et une ou plusieurs bornes inferieures sur la distance aux autres centroides. Quand les centroides se deplacent, les bornes sont decalees par le deplacement des centroides au lieu d'etre recalculees. Une observation garde son centroide sans aucun calcul de distance quand sa borne superieure est plus petite que la moitie de la distance de ce centroide au centroide le plus proche, ou plus petite que sa borne inferieure. Les distances exactes ne sont evaluees que lorsque ce test echoue, et seulement vers les centroides que les bornes ne permettent pas d'ecarter.

 Le moteur elkan conserve une borne inferieure par centroide pour chaque observation. Il ecarte davantage de centroides, ce qui aide quand les groupes se chevauchent, mais la mise a jour des bornes coute une quantite proportionnelle a n\*k par iteration. Le moteur hamerly conserve une seule borne inferieure par observation, la distance au deuxieme centroide le plus proche. Sa mise a jour coute une quantite proportionnelle a n, moins chere, mais un test qui echoue force un parcours complet de tous les centroides.

 L'elagage devient efficace une fois que les observations se stabilisent dans des groupes, donc le gain apparait sur de grands jeux de donnees ayant une vraie structure de groupes. Sur des donnees petites ou sans structure le surcout de gestion n'est pas amorti et le moteur legacy est aussi rapide. Le reglage par defaut #strong[auto]; choisit elkan quand il y a au moins 2000 observations et au moins 4 groupes, et le moteur legacy sinon.


== Fonction(s) utilisée(s)

statset statget rng table

== Exemples

Classer deux groupes.

``````matlab
X = [0 0; 0 1; 5 5; 5 6];
[idx, C] = kmeans(X, 2, 'Start', [0 0; 5 5])
``````

Tracer trois groupes et leurs centroïdes.

``````matlab
f = figure();
X = [-2.0 -1.1;
     -1.7 -0.8;
     -1.4 -1.2;
     -1.5 -0.6;
      0.2  1.8;
      0.5  2.1;
      0.8  1.7;
      0.4  1.4;
      2.4 -0.2;
      2.7  0.1;
      3.0 -0.3;
      2.5 -0.6];
start = [-1.7 -0.8; 0.5 2.1; 2.7 0.1];
[idx, C] = kmeans(X, 3, 'Start', start);
scatter(X(:, 1), X(:, 2), 48, idx, 'filled');
hold on;
plot(C(:, 1), C(:, 2), 'kx', 'MarkerSize', 12, 'LineWidth', 3);
axis equal;
title('Groupes k-means et centroides');
xlabel('x1');
ylabel('x2');
``````


#align(center)[#image("kmeans_1.svg")]
Tracer une initialisation aléatoire reproductible.

``````matlab
f = figure();
rng(4);
t = linspace(0, 2 * pi, 24)';
X1 = [cos(t) - 2, 0.4 * sin(t)];
X2 = [0.5 * cos(t) + 1.5, sin(t) + 1.2];
X3 = [0.6 * cos(t) + 2.7, 0.6 * sin(t) - 1.2];
X = [X1; X2; X3];
[idx, C] = kmeans(X, 3, 'Start', 'plus', 'Replicates', 4);
scatter(X(:, 1), X(:, 2), 36, idx, 'filled');
hold on;
plot(C(:, 1), C(:, 2), 'kx', 'MarkerSize', 12, 'LineWidth', 3);
axis equal;
title('Depart aleatoire k-means reproductible');
xlabel('x1');
ylabel('x2');
``````


#align(center)[#image("kmeans_2.svg")]
Tracer des groupes calculés avec la distance cityblock.

``````matlab
f = figure();
X = [-3 -1;
     -2 -1;
     -2  0;
     -1 -1;
      0  2;
      1  2;
      1  3;
      2  2;
      3 -2;
      4 -2;
      4 -1;
      5 -2];
start = [-2 -1; 1 2; 4 -2];
[idx, C, sumd] = kmeans(X, 3, 'Start', start, 'Distance', 'cityblock');
scatter(X(:, 1), X(:, 2), 48, idx, 'filled');
hold on;
plot(C(:, 1), C(:, 2), 'kx', 'MarkerSize', 12, 'LineWidth', 3);
axis equal;
title('k-means avec distance cityblock');
xlabel('x1');
ylabel('x2');
``````


#align(center)[#image("kmeans_3.svg")]

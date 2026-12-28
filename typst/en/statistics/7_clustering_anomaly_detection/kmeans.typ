#import "../nelson_help.typ": *

= kmeans <statistics:7_clustering_anomaly_detection.kmeans>

k-means clustering.

== Syntax

- #raw("idx = kmeans(X, k)");
- #raw("idx = kmeans(X, k, 'Distance', distance)");
- #raw("idx = kmeans(X, k, 'Start', start)");
- #raw("idx = kmeans(X, k, 'Engine', engine)");
- #raw("[idx, C, sumd, D] = kmeans(...)");

== Input argument

/ X: real full numeric matrix. Rows are observations and columns are variables.
/ k: positive integer number of clusters. Use \[\] only when Start is a numeric array.
/ distance: distance name: 'sqeuclidean', 'squaredeuclidean', 'cityblock', 'cosine', 'correlation', or 'hamming'.
/ start: initial centroid choice: 'plus', 'sample', 'uniform', 'cluster', a k-by-p matrix, or a k-by-p-by-r array.
/ engine: squared Euclidean assignment engine: 'auto' (default), 'legacy', 'elkan', or 'hamerly'. This is a performance choice only; every engine returns the same result. 'elkan' and 'hamerly' skip centroid distance computations using the triangle inequality and speed up large clustered data. 'auto' selects the engine from the problem size. Engines other than 'legacy' apply only to the squared Euclidean distance.

== Output argument

/ idx: double column vector of cluster indices.
/ C: k-by-p matrix of centroid locations.
/ sumd: k-by-1 vector of within-cluster sums of point-to-centroid distances.
/ D: n-by-k matrix of distances from each observation to each centroid.

== Description

#strong[kmeans]; partitions observations into k clusters by iteratively assigning each observation to the nearest centroid and recomputing centroids from assigned observations.

 Random starts use Nelson's global random generator. Use #strong[rng]; before calling #strong[kmeans];, or pass #strong[Options]; created by #strong[statset]; with a #strong[RandStream]; in #strong[Streams];, for reproducible random initialization.

 For the squared Euclidean distance the assignment step can run on one of three engines, selected by #strong[Engine];. The engines return the same clustering; they differ only in how many point to centroid distances they evaluate at each iteration.

 The legacy engine computes the distance from every observation to every centroid at each iteration, at a cost proportional to n\*k\*p, where n is the number of observations, k the number of clusters and p the number of variables.

 The elkan and hamerly engines use the triangle inequality to skip distances that cannot change an assignment. For each observation they keep an upper bound on the distance to its assigned centroid and one or more lower bounds on the distance to the other centroids. When the centroids move, the bounds are shifted by the centroid displacements instead of being recomputed. An observation keeps its current centroid without any distance evaluation when its upper bound is smaller than half the distance from that centroid to the nearest other centroid, or smaller than its lower bound. Only when this test fails are exact distances evaluated, and only to the centroids the bounds cannot rule out.

 The elkan engine keeps one lower bound per centroid for every observation. It rules out more centroids, which helps when clusters overlap, but updating the bounds costs an amount proportional to n\*k per iteration. The hamerly engine keeps a single lower bound per observation, the distance to the second closest centroid. Its bound update costs an amount proportional to n, which is cheaper, but a failed test forces a full scan of all centroids.

 The pruning becomes effective once observations settle into stable clusters, so the speedup appears on large data sets that have real cluster structure. On small or unstructured data the extra bookkeeping is not repaid and the legacy engine is as fast. The default #strong[auto]; setting selects elkan when there are at least 2000 observations and at least 4 clusters, and the legacy engine otherwise.


== Used function(s)

statset statget rng table

== Examples

Cluster two groups.

``````matlab
X = [0 0; 0 1; 5 5; 5 6];
[idx, C] = kmeans(X, 2, 'Start', [0 0; 5 5])
``````

Plot three clusters and their centroids.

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
title('k-means clusters and centroids');
xlabel('x1');
ylabel('x2');
``````


#align(center)[#image("kmeans_1.svg")]
Plot a reproducible random initialization.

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
title('Reproducible k-means random start');
xlabel('x1');
ylabel('x2');
``````


#align(center)[#image("kmeans_2.svg")]
Plot clusters computed with cityblock distance.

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
title('k-means with cityblock distance');
xlabel('x1');
ylabel('x2');
``````


#align(center)[#image("kmeans_3.svg")]

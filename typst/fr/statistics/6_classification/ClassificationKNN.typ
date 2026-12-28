#import "../nelson_help.typ": *

= ClassificationKNN <statistics:6_classification.ClassificationKNN>

Modèle de classification par k plus proches voisins.

== Syntaxe

- #raw("mdl = fitcknn(X, Y)");
- #raw("mdl = fitcknn(X, Y, Name, Value)");
- #raw("label = predict(mdl, Xnew)");
- #raw("[label, score, cost] = predict(mdl, Xnew)");

== Argument d'entrée

/ X: matrice numérique : les lignes sont les observations et les colonnes sont les prédicteurs.
/ Y: vecteur : étiquettes de classes, une étiquette pour chaque ligne de X.
/ Name, Value: arguments nom-valeur optionnels acceptés par la fonction d'ajustement correspondante.

== Argument de sortie

/ mdl: objet modèle de classification renvoyé par la fonction d'ajustement.
/ label: étiquettes de classes prédites pour de nouvelles observations.
/ score: scores de classes ou valeurs apparentées aux probabilités a posteriori lorsque le modèle les fournit.

== Description

ClassificationKNN stocke un classifieur par plus proches voisins avec ses prédicteurs d'apprentissage, ses étiquettes, sa distance et son nombre de voisins.

 Créez cet objet avec fitcknn. Utilisez predict pour classer des observations à partir de leurs voisins les plus proches.


== Fonction(s) utilisée(s)

fitcknn predict

== Exemple

Entraîner un classifieur par plus proches voisins et classer deux observations.

``````matlab
X = [0 0; 0 1; 1 0; 5 5; 5 6; 6 5];
Y = [1; 1; 1; 2; 2; 2];
mdl = fitcknn(X, Y, 'NumNeighbors', 3);
label = predict(mdl, [0.2 0.1; 5.2 5.1])
``````


== Voir aussi

#nlink(<statistics:5_regression.predict>)[predict];, #nlink(<statistics:6_classification.fitcknn>)[fitcknn];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

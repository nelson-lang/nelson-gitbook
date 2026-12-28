#import "../nelson_help.typ": *

= ClassificationDiscriminant <statistics:6_classification.ClassificationDiscriminant>

Modèle de classification par analyse discriminante.

== Syntaxe

- #raw("mdl = fitcdiscr(X, Y)");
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

ClassificationDiscriminant stocke un classifieur par analyse discriminante entraîne à partir de prédicteurs et d'étiquettes de classes.

 Créez cet objet avec fitcdiscr. Utilisez predict pour classer de nouvelles observations lorsque le modèle prend en charge la prédiction.


== Fonction(s) utilisée(s)

fitcdiscr predict

== Exemple

Entraîner un classifieur discriminant et classer deux observations.

``````matlab
X = [0 0; 0 1; 1 0; 5 5; 5 6; 6 5];
Y = [1; 1; 1; 2; 2; 2];
mdl = fitcdiscr(X, Y);
label = predict(mdl, [0.2 0.1; 5.2 5.1])
``````


== Voir aussi

#nlink(<statistics:5_regression.predict>)[predict];, #nlink(<statistics:6_classification.fitcdiscr>)[fitcdiscr];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

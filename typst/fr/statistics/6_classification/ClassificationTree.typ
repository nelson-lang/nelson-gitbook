#import "../nelson_help.typ": *

= ClassificationTree <statistics:6_classification.ClassificationTree>

Modèle d'arbre de classification.

== Syntaxe

- #raw("mdl = fitctree(X, Y)");
- #raw("label = predict(mdl, Xnew)");
- #raw("[label, score, cost, node] = predict(mdl, Xnew)");

== Argument d'entrée

/ X: matrice numérique : les lignes sont les observations et les colonnes sont les prédicteurs.
/ Y: vecteur : étiquettes de classes, une étiquette pour chaque ligne de X.
/ Name, Value: arguments nom-valeur optionnels acceptés par la fonction d'ajustement correspondante.

== Argument de sortie

/ mdl: objet modèle de classification renvoyé par la fonction d'ajustement.
/ label: étiquettes de classes prédites pour de nouvelles observations.
/ score: scores de classes ou valeurs apparentées aux probabilités a posteriori lorsque le modèle les fournit.

== Description

ClassificationTree stocke un arbre de classification construit à partir de prédicteurs et d'étiquettes de classes.

 Créez cet objet avec fitctree. Utilisez predict pour classer de nouvelles observations.


== Fonction(s) utilisée(s)

fitctree predict

== Exemple

Entraîner un arbre de classification et classer deux observations.

``````matlab
X = [0 0; 0 1; 1 0; 5 5; 5 6; 6 5];
Y = [1; 1; 1; 2; 2; 2];
mdl = fitctree(X, Y);
label = predict(mdl, [0.2 0.1; 5.2 5.1])
``````


== Voir aussi

#nlink(<statistics:5_regression.predict>)[predict];, #nlink(<statistics:6_classification.fitctree>)[fitctree];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

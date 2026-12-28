#import "../nelson_help.typ": *

= ClassificationECOC <statistics:6_classification.ClassificationECOC>

Modèle de classification par codes correcteurs d'erreurs.

== Syntaxe

- #raw("mdl = fitcecoc(X, Y)");
- #raw("label = predict(mdl, Xnew)");
- #raw("[label, score] = predict(mdl, Xnew)");

== Argument d'entrée

/ X: matrice numérique : les lignes sont les observations et les colonnes sont les prédicteurs.
/ Y: vecteur : étiquettes de classes, une étiquette pour chaque ligne de X.
/ Name, Value: arguments nom-valeur optionnels acceptés par la fonction d'ajustement correspondante.

== Argument de sortie

/ mdl: objet modèle de classification renvoyé par la fonction d'ajustement.
/ label: étiquettes de classes prédites pour de nouvelles observations.
/ score: scores de classes ou valeurs apparentées aux probabilités a posteriori lorsque le modèle les fournit.

== Description

ClassificationECOC stocke un classifieur multiclasses représenté par un ensemble d'apprenants binaires et un codage.

 Créez cet objet avec fitcecoc. Utilisez predict pour classer de nouvelles observations.


== Fonction(s) utilisée(s)

fitcecoc predict

== Exemple

Entraîner un classifieur multiclasses et classer trois observations.

``````matlab
X = [0 0; 0 1; 1 0; 5 5; 5 6; 6 5; 9 0; 9 1; 8 0];
Y = [1; 1; 1; 2; 2; 2; 3; 3; 3];
mdl = fitcecoc(X, Y);
label = predict(mdl, [0.2 0.1; 5.2 5.1; 8.8 0.2])
``````


== Voir aussi

#nlink(<statistics:5_regression.predict>)[predict];, #nlink(<statistics:6_classification.fitcecoc>)[fitcecoc];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

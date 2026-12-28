#import "../nelson_help.typ": *

= ClassificationSVM <statistics:6_classification.ClassificationSVM>

Modèle de classification par machine a vecteurs de support.

== Syntaxe

- #raw("mdl = fitcsvm(X, Y)");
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

ClassificationSVM stocke un classifieur a vecteurs de support, notamment les vecteurs support, les informations de noyau et les données de classes.

 Créez cet objet avec fitcsvm. Utilisez predict pour classer de nouvelles observations.


== Fonction(s) utilisée(s)

fitcsvm predict

== Exemple

Entraîner un classifieur binaire a vecteurs de support et classer deux observations.

``````matlab
X = [0 0; 0 1; 1 0; 5 5; 5 6; 6 5];
Y = [1; 1; 1; 2; 2; 2];
mdl = fitcsvm(X, Y, 'KernelFunction', 'linear');
label = predict(mdl, [0.2 0.1; 5.2 5.1])
``````


== Voir aussi

#nlink(<statistics:5_regression.predict>)[predict];, #nlink(<statistics:6_classification.fitcsvm>)[fitcsvm];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

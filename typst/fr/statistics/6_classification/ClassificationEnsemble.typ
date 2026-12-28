#import "../nelson_help.typ": *

= ClassificationEnsemble <statistics:6_classification.ClassificationEnsemble>

Modèle d'ensemble pour la classification.

== Syntaxe

- #raw("mdl = fitcensemble(X, Y)");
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

ClassificationEnsemble stocke un modèle de classification qui combine plusieurs apprenants faibles.

 Créez cet objet avec fitcensemble. Utilisez predict pour agreger les réponses des apprenants sur de nouvelles observations.


== Fonction(s) utilisée(s)

fitcensemble predict

== Exemple

Entraîner un petit ensemble de classification et classer deux observations.

``````matlab
X = [0 0; 0 1; 1 0; 5 5; 5 6; 6 5];
Y = [1; 1; 1; 2; 2; 2];
mdl = fitcensemble(X, Y, 'NumLearningCycles', 3);
label = predict(mdl, [0.2 0.1; 5.2 5.1])
``````


== Voir aussi

#nlink(<statistics:5_regression.predict>)[predict];, #nlink(<statistics:6_classification.fitcensemble>)[fitcensemble];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

#import "../nelson_help.typ": *

= RegressionEnsemble <statistics:5_regression.RegressionEnsemble>

Modèle d'ensemble pour la régression.

== Syntaxe

- #raw("mdl = fitrensemble(X, y)");
- #raw("yfit = predict(mdl, Xnew)");

== Argument d'entrée

/ X: matrice numérique : les lignes sont les observations et les colonnes sont les prédicteurs.
/ y: vecteur numérique : réponses, une valeur pour chaque ligne de X.
/ Name, Value: arguments nom-valeur optionnels acceptés par la fonction d'ajustement correspondante.

== Argument de sortie

/ mdl: objet modèle de régression renvoyé par la fonction d'ajustement.
/ yfit: réponses prédites pour de nouvelles observations.

== Description

RegressionEnsemble stocke un modèle de régression qui combine plusieurs apprenants faibles.

 Créez cet objet avec fitrensemble. Utilisez predict pour agreger les réponses des apprenants sur de nouvelles observations.


== Fonction(s) utilisée(s)

fitrensemble predict

== Exemple

Entraîner un ensemble de régression et prédire deux réponses.

``````matlab
X = [1 1; 2 1; 3 2; 4 3; 5 3; 6 4];
y = 1 + 2 * X(:,1) - X(:,2);
mdl = fitrensemble(X, y, 'NumLearningCycles', 3);
yfit = predict(mdl, [7 4; 8 5])
``````


== Voir aussi

#nlink(<statistics:5_regression.predict>)[predict];, #nlink(<statistics:5_regression.fitrensemble>)[fitrensemble];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

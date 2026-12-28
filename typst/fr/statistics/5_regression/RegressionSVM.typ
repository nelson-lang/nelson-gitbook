#import "../nelson_help.typ": *

= RegressionSVM <statistics:5_regression.RegressionSVM>

Modèle de régression par machine a vecteurs de support.

== Syntaxe

- #raw("mdl = fitrsvm(X, y)");
- #raw("yfit = predict(mdl, Xnew)");

== Argument d'entrée

/ X: matrice numérique : les lignes sont les observations et les colonnes sont les prédicteurs.
/ y: vecteur numérique : réponses, une valeur pour chaque ligne de X.
/ Name, Value: arguments nom-valeur optionnels acceptés par la fonction d'ajustement correspondante.

== Argument de sortie

/ mdl: objet modèle de régression renvoyé par la fonction d'ajustement.
/ yfit: réponses prédites pour de nouvelles observations.

== Description

RegressionSVM stocke un modèle de régression a vecteurs de support, notamment les vecteurs support, les informations de noyau et les données de réponse.

 Créez cet objet avec fitrsvm. Utilisez predict pour estimer les réponses de nouvelles observations.


== Fonction(s) utilisée(s)

fitrsvm predict

== Exemple

Entraîner un modèle de régression a vecteurs de support et prédire deux réponses.

``````matlab
X = [1 1; 2 1; 3 2; 4 3; 5 3; 6 4];
y = 1 + 2 * X(:,1) - X(:,2);
mdl = fitrsvm(X, y, 'KernelFunction', 'linear');
yfit = predict(mdl, [7 4; 8 5])
``````


== Voir aussi

#nlink(<statistics:5_regression.predict>)[predict];, #nlink(<statistics:5_regression.fitrsvm>)[fitrsvm];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

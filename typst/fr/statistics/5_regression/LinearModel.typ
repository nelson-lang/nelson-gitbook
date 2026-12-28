#import "../nelson_help.typ": *

= LinearModel <statistics:5_regression.LinearModel>

Modèle de régression linéaire.

== Syntaxe

- #raw("mdl = fitlm(X, y)");
- #raw("mdl = fitlm(X, y, modelspec)");
- #raw("yfit = predict(mdl, Xnew)");

== Argument d'entrée

/ X: matrice numérique : les lignes sont les observations et les colonnes sont les prédicteurs.
/ y: vecteur numérique : réponses, une valeur pour chaque ligne de X.
/ Name, Value: arguments nom-valeur optionnels acceptés par la fonction d'ajustement correspondante.

== Argument de sortie

/ mdl: objet modèle de régression renvoyé par la fonction d'ajustement.
/ yfit: réponses prédites pour de nouvelles observations.

== Description

LinearModel stocke un modèle de régression linéaire ajusté, notamment les coefficients, les noms des prédicteurs et les informations de réponse.

 Créez cet objet avec fitlm. Utilisez predict pour évaluer les réponses ajustées pour de nouveaux prédicteurs.


== Fonction(s) utilisée(s)

fitlm predict

== Exemple

Ajuster un modèle linéaire et prédire deux réponses.

``````matlab
X = [1 1; 2 1; 3 2; 4 3; 5 3; 6 4];
y = 1 + 2 * X(:,1) - X(:,2);
mdl = fitlm(X, y);
yfit = predict(mdl, [7 4; 8 5])
``````


== Voir aussi

#nlink(<statistics:5_regression.predict>)[predict];, #nlink(<statistics:5_regression.fitlm>)[fitlm];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

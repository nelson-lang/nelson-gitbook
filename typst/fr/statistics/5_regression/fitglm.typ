#import "../nelson_help.typ": *

= fitglm <statistics:5_regression.fitglm>

Ajuste un modèle de régression linéaire generalise.

== Syntaxe

- #raw("mdl = fitglm(X, y)");
- #raw("mdl = fitglm(X, y, modelspec)");
- #raw("mdl = fitglm(X, y, ..., Name, Value)");
- #raw("yfit = predict(mdl, Xnew)");

== Description

#strong[fitglm]; crée un objet #strong[GeneralizedLinearModel]; à partir des prédicteurs numériques #strong[X]; et de la réponse #strong[y];.

 Les distributions prises en charge sont #strong[normal];, #strong[binomial]; et #strong[poisson];. Les liens pris en charge sont #strong[identity];, #strong[log]; et #strong[logit];, avec des valeurs par défaut canoniques pour chaque distribution.

 Les specifications de modèle prises en charge incluent #strong[constant];, #strong[linear];, #strong[interactions];, #strong[quadratic];, #strong[purequadratic]; et les matrices de termes numériques. Les arguments nom-valeur incluent #strong[Distribution];, #strong[Link];, #strong[Intercept];, #strong[PredictorNames];, #strong[ResponseName];, #strong[MaxIter]; et #strong[TolFun];.


== Exemple

``````matlab
X = [0; 1; 2; 3; 4; 5; 6; 7];
y = [1; 1; 2; 3; 5; 8; 13; 21];
mdl = fitglm(X, y, 'Distribution', 'poisson');
yfit = predict(mdl, [2; 4; 6])
``````


== Voir aussi

#nlink(<statistics:5_regression.fitlm>)[fitlm];, #nlink(<statistics:5_regression.regress>)[regress];, #nlink(<statistics:5_regression.robustfit>)[robustfit];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

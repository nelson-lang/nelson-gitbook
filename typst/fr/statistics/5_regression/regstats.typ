#import "../nelson_help.typ": *

= regstats <statistics:5_regression.regstats>

Statistiques de diagnostic de régression.

== Syntaxe

- #raw("stats = regstats(y, X)");
- #raw("stats = regstats(y, X, modelspec)");
- #raw("stats = regstats(y, X, modelspec, StatNames)");

== Description

#strong[regstats]; ajuste un modèle de régression linéaire du vecteur réponse #strong[y]; sur la matrice de prédicteurs #strong[X]; et retourne des statistiques de diagnostic dans une structure.

 Le modèle inclut une constante par défaut. Les specifications de modèle supportées sont #strong[linear];, #strong[additive];, #strong[interactions];, #strong[quadratic];, #strong[purequadratic];, un degré entier positif ou une matrice numérique d'exposants de termes.

 #strong[StatNames]; peut être #strong[all];, un scalaire texte ou un tableau cellulaire de noms. Les noms supportés incluent #strong[Q];, #strong[R];, #strong[beta];, #strong[covb];, #strong[yhat];, #strong[r];, #strong[mse];, #strong[rsquare];, #strong[adjrsquare];, #strong[leverage];, #strong[hatmat];, #strong[s2\_i];, #strong[beta\_i];, #strong[standres];, #strong[studres];, #strong[dfbetas];, #strong[dffit];, #strong[dffits];, #strong[covratio];, #strong[cookd];, #strong[tstat];, #strong[fstat]; et #strong[dwstat];.


== Exemples

``````matlab
X = [1 5; 2 4; 3 6; 4 8; 5 7; 6 9];
y = [3.2; 4.1; 5.9; 7.8; 8.4; 10.2];
stats = regstats(y, X, 'linear', {'beta', 'rsquare', 'tstat'})
``````

``````matlab
X = [1 5; 2 4; 3 6; 4 8; 5 7; 6 9];
y = [3.2; 4.1; 5.9; 7.8; 8.4; 10.2];
stats = regstats(y, X, 'interactions', {'yhat', 'r'})
``````


== Voir aussi

#nlink(<statistics:5_regression.regress>)[regress];, #nlink(<statistics:5_regression.robustfit>)[robustfit];, #nlink(<statistics:5_regression.ridge>)[ridge];, #nlink(<statistics:5_regression.lasso>)[lasso];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

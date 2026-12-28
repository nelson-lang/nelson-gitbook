#import "../nelson_help.typ": *

= sequentialfs <statistics:8_dimension_reduction_feature_selection.sequentialfs>

Sélection séquentielle de variables avec un critère utilisateur.

== Syntaxe

- #raw("tf = sequentialfs(fun, X, y)");
- #raw("tf = sequentialfs(fun, X1, ..., XN, Name, Value)");
- #raw("[tf, history] = sequentialfs(...)");

== Description

#strong[sequentialfs]; sélectionne des variables parmi les colonnes de la première entrée de données avec une fonction critère fournie par l'utilisateur.

 Les options supportées incluent CV, Direction, KeepIn, KeepOut, NFeatures, NullModel et Options. CV peut être un entier positif, none ou resubstitution.

 La structure history contient les champs In et Crit qui décrivent le masque de variables sélectionnées et la valeur du critère à chaque étape.


== Exemple

``````matlab
X = [1 0 0; 2 0 1; 3 1 0; 4 1 1; 5 2 0; 6 2 1];
y = X(:,1);
fun = @(Xt,yt,Xv,yv) sum((yv - Xv(:,1)).^2);
[tf, history] = sequentialfs(fun, X, y, 'CV', 'resubstitution', 'NFeatures', 1)
``````


== Voir aussi

#nlink(<statistics:8_dimension_reduction_feature_selection.relieff>)[relieff];, #nlink(<statistics:9_design_of_experiments.statset>)[statset];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

#import "nelson_help.typ": *

= deval <ode_solvers:deval>

Évaluer une solution EDO.

== Syntaxe

- #raw("y = deval(sol, t)");
- #raw("[y, yp] = deval(sol, t)");

== Description

#strong[deval]; interpole une structure de solution ou un objet résultat retourné par un solveur EDO.

 

#table(
  columns: 2,
  [Élément], [Détails], 
  [Solution en entrée], [Structure ou objet résultat retourné par les solveurs ODE, DDE ou BVP.], 
  [Points d'évaluation], [Valeurs #strong[t]; ou #strong[x]; dans l'intervalle calculé.], 
  [Sorties], [Valeurs #strong[y]; et dérivées optionnelles #strong[yp];, une colonne par point d'évaluation.], 
  [Usage], [Sortie dense, trace, post-traitement et comparaison de solutions.], 
)
 Le résultat contient une ligne par variable d'état et une colonne par point d'évaluation. Cette forme est utilisée pour les vecteurs ligne et colonne de temps d'évaluation. Les points d'évaluation doivent rester dans l'intervalle de la solution. La seconde sortie optionnelle retourne la dérivée aux mêmes points.


== Exemple

``````matlab
sol = ode45(@(t,y) -y, [0 1], 1);
[y, yp] = deval(sol, [0; 0.5; 1])
``````


== Voir aussi

#nlink(<ode_solvers:odextend>)[odextend];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

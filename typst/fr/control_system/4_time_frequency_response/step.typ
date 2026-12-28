#import "../nelson_help.typ": *

= step <control_system:4_time_frequency_response.step>

Réponse indicielle d'un système dynamique.

== Syntaxe

- #raw("[y, t, x] = step(sys)");
- #raw("[y, t, x] = step(sys, t)");
- #raw("[y, t, x] = step(sys, tFinal)");
- #raw("[y, t, x] = step(sys, [t0, tFinal])");

== Argument d'entrée

/ sys: un modèle lti.
/ t: Vecteur temps.
/ tFinal: Temps final pour la réponse indicielle : scalaire.
/ \[t0, tFinal\]: Plage de temps pour la réponse indicielle : vecteur à deux éléments.

== Argument de sortie

/ y: Données de réponse simulées : matrice ou vecteur.
/ t: Vecteur temps : vecteur.
/ x: Trajectoires d'état : matrice ou vecteur.

== Description

La fonction calcule et trace la réponse indicielle du système dynamique pour les conditions et l'intervalle de temps fournis.


== Exemple

``````matlab
A = [-10 -20 -30;1  0  0; 0  1  0];
B = [1;   0;   0];
C = [0   0   1];
D = 0;
T = [0:0.1:1];
U = zeros(size(T, 1), size(T, 2));
X0 = [0.1 0.1 0.1];
sys = ss(A, B, C, D);
step(sys);

``````


#align(center)[#image("step.svg")]

== Voir aussi

#nlink(<control_system:2_model_conversion_interconnection.gensig>)[gensig];, #nlink(<control_system:4_time_frequency_response.lsim>)[lsim];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
)

// Auteur: Allan CORNET

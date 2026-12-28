#import "../nelson_help.typ": *

= initial <control_system:4_time_frequency_response.initial>

Conditions initiales et configurations de simulation.

== Syntaxe

- #raw("[y, t, x] = initial(sys, x0)");
- #raw("[y, t, x] = initial(sys, x0, Tfinal)");
- #raw("[y, t, x] = initial(sys, x0, t)");
- #raw("[y, t, x] = initial(sys, x0, [t0, tFinal])");
- #raw("initial(...)");

== Argument d'entrée

/ sys: un modèle lti.
/ x0: Valeurs initiales de l'état : vecteur.
/ t: Échantillons de temps : vecteur.
/ tFinal: Temps de fin pour la réponse à l'étape : scalaire.
/ \[t0, tFinal\]: Plage de temps pour la réponse à l'étape : vecteur à deux éléments.

== Argument de sortie

/ y: Données de réponse simulées : matrice ou vecteur.
/ tOut: Vecteur temps : vecteur.
/ x: Trajectoires d'état : matrice ou vecteur.

== Description

#strong[\[y, tOut\] \= initial(sys, x0)]; calcule la réponse initiale non forcée (y) du système dynamique #strong[sys]; à partir de l'état initial spécifié #strong[x0];.

 Le vecteur temps #strong[tOut]; est fourni dans les unités de temps de #strong[sys];, et la fonction initial s'adapte automatiquement les pas de temps et la durée de la simulation en fonction de la dynamique du système.

 Lorsque vous utilisez #strong[\[y, tOut\] \= initial(sys, x0, tFinal)];, la fonction simule la réponse de t \= 0 à l'heure finale t \= tFinal.

 De même, #strong[\[y, tOut\] \= initial(sys, x0, \[t0, tFinal\])]; simule la réponse de t0 à tFinal.

 De plus, #strong[\[y, tOut\] \= initial(sys, x0, t)]; renvoie la réponse initiale de #strong[sys]; aux moments spécifiés dans le vecteur #strong[t];.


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
initial(sys, X0);

``````


#align(center)[#image("initial.svg")]

== Voir aussi

#nlink(<control_system:4_time_frequency_response.step>)[step];, #nlink(<control_system:4_time_frequency_response.lsim>)[lsim];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
)

// Auteur: Allan CORNET

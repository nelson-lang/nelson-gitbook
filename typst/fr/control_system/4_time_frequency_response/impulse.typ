#import "../nelson_help.typ": *

= impulse <control_system:4_time_frequency_response.impulse>

Réponse impulsionnelle d'un système dynamique.

== Syntaxe

- #raw("[y, t, x] = impulse(sys)");
- #raw("[y, t, x] = impulse(sys, tFinal)");
- #raw("[y, t, x] = impulse(sys, [t0, tFinal])");
- #raw("[y, t, x] = impulse(sys, t)");
- #raw("impulse(...)");

== Argument d'entrée

/ sys: un modèle lti.
/ t: Échantillons temporels : vecteur.
/ tFinal: Temps de fin pour la réponse à l'échelon : scalaire.
/ \[t0, tFinal\]: Plage temporelle pour la réponse à l'échelon : vecteur à deux éléments.

== Argument de sortie

/ y: Données de réponse simulée : matrice ou vecteur.
/ tOut: Vecteur temporel : vecteur.
/ x: Trajectoires d'état : matrice ou vecteur.

== Description

Calcule et trace la réponse impulsionnelle du système dynamique pour un signal impulsionnel appliqué en entrée.


== Exemple

``````matlab
sys = tf(4,[1 2 10]);
t = 0:0.05:5;
f = figure();
impulse(sys,t);
``````


#align(center)[#image("impulse.svg")]

== Voir aussi

#nlink(<control_system:4_time_frequency_response.step>)[step];, #nlink(<control_system:4_time_frequency_response.lsim>)[lsim];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
)

// Auteur: Allan CORNET

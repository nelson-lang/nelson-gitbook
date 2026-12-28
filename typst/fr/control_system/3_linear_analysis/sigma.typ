#import "../nelson_help.typ": *

= sigma <control_system:3_linear_analysis.sigma>

Réponse en valeurs singulières d'un modèle LTI.

== Syntaxe

- #raw("sigma(sys)");
- #raw("sv = sigma(sys, w)");
- #raw("[sv, wout] = sigma(sys, w)");

== Argument d'entrée

/ sys: Modèle LTI.
/ w: Vecteur de fréquences en rad\/s.

== Argument de sortie

/ sv: Valeurs singulières pour chaque fréquence.
/ wout: Vecteur de fréquences.

== Description

#strong[sigma]; calcule les valeurs singulières de la réponse fréquentielle.


== Exemples

``````matlab
sys = tf(2, [1 1]); [sv, w] = sigma(sys, [1 2 4])
``````

Tracer la réponse fréquentielle en valeurs singulières.

``````matlab
sigma(tf(2, [1 1]));
``````


#align(center)[#image("sigma.svg")]

== Voir aussi

#nlink(<control_system:3_linear_analysis.freqresp>)[freqresp];, #nlink(<control_system:3_linear_analysis.bode>)[bode];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Auteur: Allan CORNET

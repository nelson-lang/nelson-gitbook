#import "../nelson_help.typ": *

= nyquist <control_system:3_linear_analysis.nyquist>

Diagramme de Nyquist de la réponse en fréquence.

== Syntaxe

- #raw("nyquist(sys)");
- #raw("nyquist(sys, w)");
- #raw("[re, im, wout] = nyquist(sys)");
- #raw("[re, im, wout] = nyquist(sys, w)");

== Argument d'entrée

/ sys: Système dynamique
/ w: Fréquences : vecteur ou {wmin,wmax}

== Argument de sortie

/ re: Partie réelle de la réponse du système
/ im: Partie imaginaire de la réponse du système
/ wout: Fréquences

== Description

La fonction Nyquist,#strong[nyquist(sys)];, génère une représentation graphique connue sous le nom de tracé de Nyquist, illustrant la réponse en fréquence d'un modèle de système dynamique représenté par sys.

 Ce tracé affiche les composantes réelle et imaginaire de la réponse du système selon la fréquence.

 Le contour de nyquist couvre les fréquences positives et négatives.

 Le tracé inclut également des flèches indiquant le sens d'augmentation de la fréquence pour chaque branche.


== Exemples

``````matlab
f = figure();
sys = tf([1, 1, 3, 3], [1, -3, 3, -1])
nyquist(sys);

``````


#align(center)[#image("nyquist_1.svg")]
``````matlab
H = tf([2 5 1], [1 2 3]);
[re, im, wout] = nyquist(H);

``````

``````matlab
f = figure();
      H = tf([2 5 1], [1 2 3]);
nyquist(H);

``````


#align(center)[#image("nyquist_2.svg")]

== Voir aussi

#nlink(<control_system:3_linear_analysis.bode>)[bode];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
)

// Auteur: Allan CORNET

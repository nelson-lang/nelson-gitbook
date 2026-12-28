#import "../nelson_help.typ": *

= tfdata <control_system:1_dynamic_system_models.tfdata>

Accède aux données d'un modèle en fonction de transfert.

== Syntaxe

- #raw("[numerator, denominator] = tfdata(sys)");
- #raw("[numerator, denominator, Ts] = tfdata(sys)");
- #raw("[numerator, denominator] = tfdata(sys, 'v')");
- #raw("sys = tf(numerator, denominator)");
- #raw("sys = tf(numerator, denominator, Ts)");

== Argument d'entrée

/ sys: un modèle LTI.

== Argument de sortie

/ numerator: tableau de cellules de vecteurs ligne, un par voie, ou un vecteur ligne avec #strong['v']; et une entrée et une sortie.
/ denominator: tableau de cellules de vecteurs ligne, un par voie, ou un vecteur ligne avec #strong['v']; et une entrée et une sortie.
/ Ts: Temps d'échantillonnage Ts, par défaut : en secondes

== Description

La fonction #strong[tfdata(sys)]; récupère les coefficients du numérateur et du dénominateur ainsi que le temps d'échantillonnage (si présent) du modèle de fonction de transfert.

 Les coefficients sont des tableaux de cellules, avec une ligne par sortie et une colonne par entrée. #strong[tfdata(sys, 'v')]; renvoie des vecteurs ligne pour un modèle à une entrée et une sortie.


== Exemple

``````matlab
numerator = 10;
denominator = [20, 33, 44];
sys = tf(numerator, denominator)
[num, den] = tfdata(sys)
[num, den] = tfdata(sys, 'v')
``````


== Voir aussi

#nlink(<control_system:1_dynamic_system_models.tf>)[tf];, #nlink(<control_system:1_dynamic_system_models.zpkdata>)[zpkdata];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
)

// Auteur: Allan CORNET

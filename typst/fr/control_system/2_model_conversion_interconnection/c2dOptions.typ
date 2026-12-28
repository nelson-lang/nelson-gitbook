#import "../nelson_help.typ": *

= c2dOptions <control_system:2_model_conversion_interconnection.c2dOptions>

Options de la conversion du temps continu au temps discret.

== Syntaxe

- #raw("opts = c2dOptions()");
- #raw("opts = c2dOptions(name, value, ...)");

== Argument d'entrée

/ Method: 'zoh' (par défaut), 'foh', 'impulse', 'tustin', 'matched', 'least-squares' ou 'damped'. 'damped' est réservée aux modèles creux, qui n'existent pas encore : c2d provoque une erreur.
/ PrewarpFrequency: fréquence où la méthode 'tustin' est exacte, 0 (par défaut) pour aucune correction.
/ FitOrder: ordre du modèle pour la méthode 'least-squares', 'auto' par défaut.
/ ThiranOrder: ordre du filtre qui approche la fraction de période d'échantillonnage des retards, pour les méthodes 'tustin' et 'matched'. 0 (par défaut) arrondit les retards.
/ DelayModeling: 'delay' (par défaut), ou 'state' pour représenter les retards d'un modèle ss par des états.

== Argument de sortie

/ opts: options pour c2d.

== Description

Les noms peuvent être abrégés. Les propriétés de #strong[opts]; peuvent être modifiées ensuite.

 'least-squares' cherche le modèle stable à temps discret dont la réponse en fréquence est la plus proche de celle du modèle à temps continu, jusqu'à la moitié de la fréquence d'échantillonnage.


== Exemple

``````matlab
sys = tf([1 2], [1 3 5], 'InputDelay', 0.25);
opts = c2dOptions('Method', 'tustin', 'PrewarpFrequency', 3, 'ThiranOrder', 2);
sysd = c2d(sys, 0.1, opts)
``````


== Voir aussi

#nlink(<control_system:2_model_conversion_interconnection.c2d>)[c2d];, #nlink(<control_system:2_model_conversion_interconnection.d2c>)[d2c];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

#import "../nelson_help.typ": *

= hanning <signal_processing:5_spectral_analysis.hanning>

Fonction de compatibilité pour la fenêtre de Hann.

== Syntaxe

- #raw("w = hanning(n)");
- #raw("w = hanning(n, option)");

== Argument d'entrée

/ n: Longueur de la fenêtre.
/ option: 'symmetric' ou 'periodic'.

== Argument de sortie

/ w: Vecteur colonne contenant la fenêtre.

== Description

#strong[hanning]; retourne la même fenêtre que #strong[hann];.


== Exemple

``````matlab
w = hanning(6, 'periodic')
``````


== Voir aussi

#nlink(<signal_processing:5_spectral_analysis.hann>)[hann];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Auteur: Allan CORNET

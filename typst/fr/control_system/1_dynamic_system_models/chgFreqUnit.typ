#import "../nelson_help.typ": *

= chgFreqUnit <control_system:1_dynamic_system_models.chgFreqUnit>

Change l'unité de fréquence d'une réponse en fréquence.

== Syntaxe

- #raw("g = chgFreqUnit(f, unit)");

== Argument d'entrée

/ f: modèle frd.
/ unit: 'rad\/TimeUnit', 'cycles\/TimeUnit', 'rad\/s', 'Hz', 'kHz', 'MHz', 'GHz' ou 'rpm'.

== Argument de sortie

/ g: modèle frd.

== Description

#strong[chgFreqUnit]; convertit les fréquences : le modèle reste le même. Affecter la propriété #strong[FrequencyUnit]; garde au contraire les nombres, et change le modèle.


== Exemple

``````matlab
f = frd([1 2 3], [1 2 3], 'FrequencyUnit', 'Hz');
g = chgFreqUnit(f, 'rad/s');
g.Frequency
``````


== Voir aussi

#nlink(<control_system:1_dynamic_system_models.frd>)[frd];, #nlink(<control_system:1_dynamic_system_models.interp>)[interp];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

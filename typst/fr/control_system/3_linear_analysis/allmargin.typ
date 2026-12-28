#import "../nelson_help.typ": *

= allmargin <control_system:3_linear_analysis.allmargin>

Marges de gain, de phase et de retard.

== Syntaxe

- #raw("S = allmargin(L)");
- #raw("S = allmargin(mag, phase, w)");
- #raw("S = allmargin(mag, phase, w, Ts)");

== Argument d'entrée

/ L: modèle en boucle ouverte.
/ mag, phase, w: gain (valeur absolue), phase en degrés et pulsations de la réponse en boucle ouverte.
/ Ts: période d'échantillonnage.

== Argument de sortie

/ S: structure contenant toutes les marges.

== Description

#strong[S]; a les champs #strong[GainMargin];, #strong[GMFrequency];, #strong[PhaseMargin];, #strong[PMFrequency];, #strong[DelayMargin];, #strong[DMFrequency]; et #strong[Stable];. #strong[Stable]; vaut 1 quand la boucle fermée par un retour négatif unitaire est stable, 0 quand elle ne l'est pas, et #strong[NaN]; quand ce n'est pas connu.

 Les marges de gain sont des valeurs absolues, les marges de phase sont en degrés, et les marges de retard sont dans l'unité de temps du modèle, ou en nombre d'échantillons en temps discret.


== Exemple

``````matlab
S = allmargin(tf(4, [1 3 3 1]))
``````


== Voir aussi

#nlink(<control_system:3_linear_analysis.margin>)[margin];, #nlink(<control_system:3_linear_analysis.bode>)[bode];, #nlink(<signal_processing:4_digital_filters.isstable>)[isstable];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

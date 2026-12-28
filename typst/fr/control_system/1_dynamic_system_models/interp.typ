#import "../nelson_help.typ": *

= interp <control_system:1_dynamic_system_models.interp>

Estime une réponse en fréquence à d'autres fréquences.

== Syntaxe

- #raw("g = interp(f, frequency)");

== Argument d'entrée

/ f: modèle frd.
/ frequency: vecteur de fréquences, dans l'unité du modèle.

== Argument de sortie

/ g: modèle frd.

== Description

Entre deux fréquences connues, le logarithme du gain et la phase varient linéairement avec le logarithme de la fréquence.

 La réponse vaut NaN en dehors de l'intervalle des fréquences connues.


== Exemple

``````matlab
f = frd([1 4 9], [1 2 3]);
g = interp(f, [1.5 2.5]);
g.ResponseData
``````


== Voir aussi

#nlink(<control_system:1_dynamic_system_models.frd>)[frd];, #nlink(<control_system:3_linear_analysis.freqresp>)[freqresp];, #nlink(<control_system:1_dynamic_system_models.fselect>)[fselect];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

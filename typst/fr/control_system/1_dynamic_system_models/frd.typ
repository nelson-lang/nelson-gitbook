#import "../nelson_help.typ": *

= frd <control_system:1_dynamic_system_models.frd>

Modèle de réponse en fréquence.

== Syntaxe

- #raw("f = frd(response, frequency)");
- #raw("f = frd(response, frequency, Ts)");
- #raw("f = frd(..., propertyName, propertyValue)");
- #raw("f = frd(sys, frequency)");
- #raw("f = frd(sys, frequency, frequencyUnit)");

== Argument d'entrée

/ response: réponse à chaque fréquence : vecteur, ou tableau de taille sorties par entrées par fréquences.
/ frequency: vecteur de fréquences réelles distinctes.
/ Ts: période d'échantillonnage, 0 (par défaut) pour un modèle à temps continu.
/ sys: modèle tf, ss ou zpk.
/ frequencyUnit: 'rad\/TimeUnit' (par défaut), 'cycles\/TimeUnit', 'rad\/s', 'Hz', 'kHz', 'MHz', 'GHz' ou 'rpm'.

== Argument de sortie

/ f: modèle frd.

== Description

#strong[frd]; crée un modèle à partir d'une réponse mesurée à certaines fréquences, ou de la réponse d'un autre modèle.

 Les propriétés #strong[ResponseData];, #strong[Frequency]; et #strong[FrequencyUnit]; contiennent les données. Les fréquences sont triées. Les retards sont conservés dans #strong[InputDelay];, #strong[OutputDelay]; et #strong[IODelay];, et ne sont pas inclus dans #strong[ResponseData];.

 Les opérateurs et les fonctions #strong[feedback];, #strong[append];, #strong[series];, #strong[parallel]; et #strong[inv]; acceptent les modèles frd. Un modèle tf, ss ou zpk combiné à un modèle frd est évalué à ses fréquences. Deux modèles frd doivent avoir les mêmes fréquences.

 #strong[bode];, #strong[nyquist];, #strong[sigma];, #strong[margin];, #strong[allmargin]; et #strong[freqresp]; utilisent les fréquences connues. Les fonctions qui ont besoin des pôles, des zéros ou d'une réponse temporelle provoquent une erreur.


== Exemple

``````matlab
w = logspace(-1, 1, 5);
f = frd(tf(1, [1 1]), w)
g = frd([1, 0.5 - 0.5i, 0.1], [1, 2, 3], 'FrequencyUnit', 'Hz')
h = feedback(f, 2);
h.ResponseData
``````


== Voir aussi

#nlink(<control_system:1_dynamic_system_models.frdata>)[frdata];, #nlink(<control_system:1_dynamic_system_models.interp>)[interp];, #nlink(<control_system:1_dynamic_system_models.fselect>)[fselect];, #nlink(<control_system:1_dynamic_system_models.chgFreqUnit>)[chgFreqUnit];, #nlink(<control_system:3_linear_analysis.freqresp>)[freqresp];, #nlink(<control_system:3_linear_analysis.bode>)[bode];, #nlink(<control_system:1_dynamic_system_models.tf>)[tf];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

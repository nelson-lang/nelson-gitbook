#import "../nelson_help.typ": *

= frdata <control_system:1_dynamic_system_models.frdata>

Données d'un modèle de réponse en fréquence.

== Syntaxe

- #raw("[response, frequency, Ts] = frdata(f)");
- #raw("response = frdata(f, 'v')");

== Argument d'entrée

/ f: modèle frd.
/ 'v': renvoie un vecteur colonne pour un modèle à une entrée et une sortie.

== Argument de sortie

/ response: réponse à chaque fréquence, sans les retards.
/ frequency: vecteur colonne des fréquences.
/ Ts: période d'échantillonnage.

== Description

#strong[frdata]; renvoie la réponse, les fréquences et la période d'échantillonnage d'un modèle frd.


== Exemple

``````matlab
f = frd([1 2 3], [10 20 30]);
[response, frequency] = frdata(f, 'v')
``````


== Voir aussi

#nlink(<control_system:1_dynamic_system_models.frd>)[frd];, #nlink(<control_system:1_dynamic_system_models.tfdata>)[tfdata];, #nlink(<control_system:1_dynamic_system_models.ssdata>)[ssdata];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

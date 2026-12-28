#import "nelson_help.typ": *

= bitget <operators:bitget>

Retourne des bits sélectionnés.

== Syntaxe

- #raw("C = bitget(A, bit)");
- #raw("C = bitget(A, bit, assumedtype)");

== Argument d'entrée

/ A: Tableau entier, ou tableau double avec valeurs entières positives.
/ bit: Position de bit entière positive.
/ assumedtype: Nom de type entier utilisé pour une entrée double.

== Argument de sortie

/ C: Tableau contenant des valeurs zéro ou un.

== Description

#strong[C \= bitget(A, bit)]; retourne la valeur du bit sélectionne pour chaque élément de #strong[A];.


== Exemple

``````matlab
R = bitget(uint8([1 2 3]), 1)
``````


== Voir aussi

#nlink(<operators:bitand>)[bitand];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Auteur: Allan CORNET

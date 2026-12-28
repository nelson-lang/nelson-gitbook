#import "nelson_help.typ": *

= setvartype <spreadsheet:setvartype>

Définir les types de données des variables sélectionnées.

== Syntaxe

- #raw("opts = setvartype(opts, selection, types)");

== Argument d'entrée

/ opts: un objet d'options d'importation (texte délimite ou feuille de calcul).
/ selection: noms de variables (chaîne de caractères, tableau de chaînes ou cellule) ou indices numériques.
/ types: un type unique applique à toutes les variables sélectionnées, ou un type par variable sélectionnée.

== Argument de sortie

/ opts: l'objet d'options d'importation mis à jour.

== Description

#strong[setvartype]; définit les types de données des variables sélectionnées d'un objet d'options d'importation, en mettant à jour #strong[VariableTypes]; et les options par variable.


== Exemple

``````matlab
opts = delimitedTextImportOptions('NumVariables', 2);
opts.VariableNames = ["id", "value"];
opts = setvartype(opts, ["id", "value"], 'double')
``````


== Voir aussi

#nlink(<spreadsheet:setvaropts>)[setvaropts];, #nlink(<spreadsheet:getvaropts>)[getvaropts];, #nlink(<spreadsheet:delimitedTextImportOptions>)[delimitedTextImportOptions];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

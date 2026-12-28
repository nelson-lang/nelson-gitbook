#import "nelson_help.typ": *

= fieldnames <data_structures:fieldnames>

Renvoie les noms des champs d'une structure ou les propriétés publiques classdef.

== Syntaxe

- #raw("names = fieldnames(st)");
- #raw("names = fieldnames(obj)");
- #raw("names = fieldnames(objArray)");

== Argument d'entrée

/ st: une structure
/ obj: un objet classdef ou un objet handle
/ objArray: un tableau d'objets classdef ou de handles

== Argument de sortie

/ names: un tableau (cell) de chaînes

== Description

#strong[fieldnames(st)]; renvoie un tableau de chaînes contenant les noms des champs de la structure d'entrée.

 Pour les objets classdef, #strong[fieldnames(obj)]; renvoie les mêmes noms de propriétés publiques que #strong[properties(obj)];.

 Pour les tableaux d'objets classdef, les noms renvoyés sont les propriétés publiques de la classe des éléments.


== Exemple

Lister les noms des propriétés publiques d'un tableau d'objets classdef.

``````matlab
clear classes
d = [tempdir(), 'nelson_help_fieldnames/'];
mkdir(d);
filewrite([d, '/NelsonHelpFieldPoint.m'], ["classdef NelsonHelpFieldPoint"; "  properties"; "    X = 0"; "    Y = 0"; "  end"; "end"]);
addpath(d);
a = NelsonHelpFieldPoint();
b = NelsonHelpFieldPoint();
names = fieldnames([a, b])
``````


== Voir aussi

#nlink(<data_structures:getfield>)[getfield];, #nlink(<handle:properties>)[properties];, #nlink(<interpreter:classdef>)[classdef];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], [support des objets classdef ajouté],
)

// Auteur: Allan CORNET

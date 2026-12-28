#import "nelson_help.typ": *

= properties <handle:properties>

Renvoie les noms des propriétés publiques d'un objet ou d'une classe.

== Syntaxe

- #raw("properties(h)");
- #raw("c = properties(h)");
- #raw("c = properties(obj)");
- #raw("c = properties(className)");

== Argument d'entrée

/ h: un objet handle
/ obj: un objet classdef
/ className: un nom de classe sous forme de chaîne, y compris les noms qualifiés par paquet

== Argument de sortie

/ c: un tableau (cell) de chaînes

== Description

#strong[properties]; renvoie un tableau de chaînes contenant les noms des propriétés publiques.

 Pour les classes classdef, les propriétés privées, protégées et limitées par liste d'accès ne sont pas listées. Les propriétés constantes peuvent être lues avec #strong[ClassName.PropertyName];.

 Pour les tableaux d'objets classdef, #strong[properties]; renvoie les propriétés publiques de la classe des éléments.

 Les propriétés dépendantes et les événements automatiques de propriétés observables sont analysés comme attributs, mais le dispatch des méthodes get\/set et les notifications automatiques restent limites.


== Exemple

Lister les propriétés publiques d'un tableau d'objets classdef.

``````matlab
clear classes
d = [tempdir(), 'nelson_help_properties/'];
mkdir(d);
filewrite([d, '/NelsonHelpPropertiesPoint.m'], ["classdef NelsonHelpPropertiesPoint"; "  properties"; "    X = 0"; "  end"; "end"]);
addpath(d);
a = NelsonHelpPropertiesPoint();
b = NelsonHelpPropertiesPoint();
p = properties([a, b])
``````


== Voir aussi

#nlink(<handle:isprop>)[isprop];, #nlink(<interpreter:classdef>)[classdef];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], [support des noms de classe classdef ajouté],
  [2.0.0], [support des tableaux d'objets classdef ajouté],
)

// Auteur: Allan CORNET

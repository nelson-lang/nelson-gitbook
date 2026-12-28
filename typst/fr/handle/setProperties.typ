#import "nelson_help.typ": *

= setProperties <handle:setProperties>

Affecte des valeurs de propriétés à partir des arguments du constructeur.

== Syntaxe

- #raw("setProperties(obj, numArgs, name1, value1, ...)");
- #raw("setProperties(obj, numArgs, arg1, ..., argN, valueOnlyName1, ...)");

== Argument d'entrée

/ obj: un objet handle dont les propriétés sont affectées.
/ numArgs: un entier positif ou nul : le nombre d'arguments fournis par le constructeur (en général nargin).
/ name1, value1, ...: des paires nom-valeur, où chaque nom est une chaîne désignant une propriété.
/ valueOnlyName1, ...: les noms des propriétés qui peuvent être affectées par valeur seule, dans l'ordre, avant les paires nom-valeur.

== Description

#strong[setProperties]; affecte des valeurs de propriétés à #strong[obj]; à partir des arguments transmis à un constructeur. C'est le compagnon du motif d'affectation des propriétés à la construction utilisé par les objets System.

 #strong[numArgs]; est le nombre d'arguments reçus par le constructeur. Tout argument fourni après les #strong[numArgs]; premiers est interprété comme le nom d'une propriété pouvant être affectée par valeur seule.

 Les premiers arguments sont consommés par position et affectés, dans l'ordre, aux noms de propriétés par valeur seule, jusqu'à ce qu'un argument soit un nom de propriété de #strong[obj];. À partir de là, les arguments restants sont lus comme des paires nom-valeur.

 Fournir plus d'arguments par valeur seule qu'il n'existe de noms de propriétés par valeur seule provoque une erreur ; une cause fréquente est un nom de propriété mal orthographié.


== Exemple

Affecter des propriétés depuis un constructeur, par valeur seule et par nom-valeur.

``````matlab
clear classes
d = [tempdir(), 'nelson_help_setProperties/'];
mkdir(d);
filewrite([d, '/NelsonHelpColor.m'], ["classdef NelsonHelpColor < handle"; "  properties"; "    R = 0"; "    G = 0"; "    B = 0"; "  end"; "  methods"; "    function obj = NelsonHelpColor(varargin)"; "      setProperties(obj, nargin, varargin{:}, 'R', 'G', 'B');"; "    end"; "  end"; "end"]);
addpath(d);
c1 = NelsonHelpColor(255, 128)
c2 = NelsonHelpColor('B', 64)
delete(c1);
delete(c2)
``````


== Voir aussi

#nlink(<handle:isprop>)[isprop];, #nlink(<handle:properties>)[properties];, #nlink(<interpreter:classdef>)[classdef];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

#import "nelson_help.typ": *

= isprop <handle:isprop>

Renvoie true si une propriété appartient a un objet ou une classe.

== Syntaxe

- #raw("res = isprop(h, propertyname)");
- #raw("res = isprop(obj, propertyname)");
- #raw("res = isprop(objArray, propertyname)");
- #raw("res = isprop(className, propertyname)");

== Argument d'entrée

/ h: un objet handle
/ obj: un objet classdef
/ className: un nom de classe sous forme de chaîne
/ propertyname: une chaîne

== Argument de sortie

/ res: un scalaire logique, ou un tableau logique de même taille que le tableau d'objets

== Description

#strong[isprop]; renvoie un logique 1 si la propriété est définie pour l'objet ou la classe, et 0 sinon.

 Pour les tableaux d'objets classdef, le résultat a la même taille que le tableau d'objets.

 Pour les classes classdef, #strong[isprop]; peut indiquer que des propriétés privées ou protégées existent. Utilisez #strong[properties]; pour lister les propriétés publiques.


== Exemple

Tester les propriétés sur un tableau de handles classdef.

``````matlab
clear classes
d = [tempdir(), 'nelson_help_isprop/'];
mkdir(d);
filewrite([d, '/NelsonHelpIsPropCounter.m'], ["classdef NelsonHelpIsPropCounter < handle"; "  properties"; "    Count = 0"; "  end"; "  properties (Access = private)"; "    Secret = 1"; "  end"; "end"]);
addpath(d);
a = NelsonHelpIsPropCounter();
b = NelsonHelpIsPropCounter();
tf = isprop([a, b], 'Count')
tfPrivate = isprop([a, b], 'Secret')
publicNames = properties([a, b])
delete([a, b])
``````


== Voir aussi

#nlink(<handle:ismethod>)[ismethod];, #nlink(<handle:properties>)[properties];, #nlink(<interpreter:classdef>)[classdef];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], [support des noms de classe classdef ajouté],
  [2.0.0], [support des tableaux d'objets classdef ajouté],
)

// Auteur: Allan CORNET

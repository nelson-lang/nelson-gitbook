#import "nelson_help.typ": *

= NFlow.ssp.readSsv <nflow_ssp:NFlow.ssp.readSsv>

Lit les valeurs de paramètres d'un fichier de jeu de paramètres (.ssv).

== Syntaxe

- #raw("pv = NFlow.ssp.readSsv(ssvFile)");

== Argument d'entrée

/ ssvFile: vecteur de caractères ou chaîne scalaire : chemin d'un fichier de jeu de paramètres (#strong[.ssv];, SSP 1.0 ou 2.0).

== Argument de sortie

/ pv: structure avec un champ par paramètre.

== Description

#strong[NFlow.ssp.readSsv]; lit les paramètres d'un fichier #strong[ssv:ParameterSet]; : les valeurs numériques (Real, Float32, Float64, les types entiers) deviennent des double, les valeurs booléennes des logical, et les autres valeurs (String, Enumeration, Binary) sont gardées telles qu'écrites. Dans un nom de paramètre qui n'est pas un nom de champ valide, les autres caractères sont remplacés par #strong[\_];.

 Un fichier qui n'est pas un jeu de paramètres est une erreur.


== Bibliographie

System Structure and Parameterization standard, Modelica Association Project SSP, versions 1.0 et 2.0.

== Exemples

Écrire des valeurs de paramètres puis les relire

``````matlab
d = tempname(); mkdir(d);
f = fullfile(d, 'p.ssv');
pv = struct('k', 2.5, 'enabled', true, 'n', int32(3));
NFlow.ssp.writeSsv(f, pv);
back = NFlow.ssp.readSsv(f)
``````

Lire le jeu de paramètres fourni avec les exemples

``````matlab
values = NFlow.ssp.readSsv([modulepath('nflow_fmi', 'root'), '/examples/ReferenceFmus.ssv'])
``````


== Voir aussi

#nlink(<nflow_ssp:NFlow.ssp.writeSsv>)[NFlow.ssp.writeSsv];, #nlink(<nflow_ssp:NFlow.ssp.read>)[NFlow.ssp.read];, #nlink(<nflow_ssp:NFlow.ssp.info>)[NFlow.ssp.info];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
)

// Auteur: Allan CORNET

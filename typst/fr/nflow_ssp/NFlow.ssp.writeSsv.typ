#import "nelson_help.typ": *

= NFlow.ssp.writeSsv <nflow_ssp:NFlow.ssp.writeSsv>

Écrit des valeurs de paramètres dans un fichier de jeu de paramètres (.ssv).

== Syntaxe

- #raw("NFlow.ssp.writeSsv(ssvFile, pv)");
- #raw("NFlow.ssp.writeSsv(ssvFile, pv, setName)");

== Argument d'entrée

/ ssvFile: vecteur de caractères : chemin du fichier #strong[.ssv]; à écrire.
/ pv: structure scalaire : un champ par paramètre.
/ setName: vecteur de caractères : nom du jeu de paramètres (par défaut : #strong['parameters'];).

== Description

#strong[NFlow.ssp.writeSsv]; écrit un fichier SSP 1.0 #strong[ssv:ParameterSet]; avec un paramètre par champ de #strong[pv]; : les valeurs #strong[logical]; deviennent Boolean, les valeurs entières Integer, les autres valeurs Real (écrites avec 15 chiffres significatifs). C'est l'inverse de #strong[NFlow.ssp.readSsv];.


== Bibliographie

System Structure and Parameterization standard, Modelica Association Project SSP, versions 1.0 et 2.0.

== Exemple

Écrire des valeurs de paramètres puis les relire

``````matlab
d = tempname(); mkdir(d);
f = fullfile(d, 'p.ssv');
pv = struct('k', 2.5, 'enabled', true, 'n', int32(3));
NFlow.ssp.writeSsv(f, pv);
back = NFlow.ssp.readSsv(f)
``````


== Voir aussi

#nlink(<nflow_ssp:NFlow.ssp.readSsv>)[NFlow.ssp.readSsv];, #nlink(<nflow_ssp:NFlow.ssp.write>)[NFlow.ssp.write];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
)

// Auteur: Allan CORNET

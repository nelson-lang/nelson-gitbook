#import "nelson_help.typ": *

= NFlow.ssp.compose <nflow_ssp:NFlow.ssp.compose>

Compose des modèles NFlow en un paquet SSP.

== Syntaxe

- #raw("sspPath = NFlow.ssp.compose(sspFile, components)");
- #raw("sspPath = NFlow.ssp.compose(sspFile, components, connections)");

== Argument d'entrée

/ sspFile: vecteur de caractères : chemin du paquet SSP (#strong[.ssp];) à écrire. Son nom est le nom du système.
/ components: tableau de structures avec les champs #strong[name]; (nom du composant) et #strong[model]; (chemin du modèle #strong[.nflow]; du composant).
/ connections: tableau de structures avec les champs #strong[startElement];, #strong[startConnector];, #strong[endElement]; et #strong[endConnector];. Les connecteurs sont les noms des ports des modèles (les noms de leurs blocs Inport et Outport) ; un #strong[startElement]; vide désigne une entrée de la composition, un #strong[endElement]; vide une sortie. Par défaut : aucune connexion.

== Argument de sortie

/ sspPath: vecteur de caractères : chemin du paquet écrit.

== Description

#strong[NFlow.ssp.compose]; exporte chaque modèle de composant en FMU FMI 3.0 avec #strong[NFlow.exportfmu];, relie les blocs FMU comme l'indiquent les connexions (les connecteurs de la composition deviennent des blocs Inport et Outport) et écrit le diagramme obtenu en paquet SSP 2.0 avec #strong[NFlow.ssp.export];. Le paquet contient les FMU : il s'exécute sans les modèles.

 Un composant ou un connecteur inconnu dans une connexion est une erreur.


== Bibliographie

System Structure and Parameterization standard, Modelica Association Project SSP, versions 1.0 et 2.0.

== Exemple

Deux copies d'un modèle de gain en série

``````matlab
d = tempname(); mkdir(d);
m = struct('version', '1.0.0', 'format', 'nflow-3', 'name', 'g', ...
  'blocks', {{struct('id', 'u', 'type', 'Inport', 'inputs', 0, 'outputs', 1, ...
    'params', struct('Port', 1)), ...
    struct('id', 'k', 'type', 'Gain', 'inputs', 1, 'outputs', 1, 'params', struct('Gain', 2)), ...
    struct('id', 'y', 'type', 'Outport', 'inputs', 1, 'outputs', 0, ...
    'params', struct('Port', 1))}}, ...
  'connections', {{struct('from', 'u', 'to', 'k', 'fromIndex', 0, 'toIndex', 0), ...
    struct('from', 'k', 'to', 'y', 'fromIndex', 0, 'toIndex', 0)}}, ...
  'sampleTime', 0.01, 'runtime', 1, 'solver', 'discrete');
model = fullfile(d, 'g.nflow');
fid = fopen(model, 'wt'); fwrite(fid, jsonencode(m)); fclose(fid);
components = struct('name', {'A', 'B'}, 'model', {model, model});
connections = struct('startElement', {'', 'A', 'B'}, 'startConnector', {'u', 'y', 'y'}, ...
  'endElement', {'A', 'B', ''}, 'endConnector', {'u', 'u', 'y'});
f = NFlow.ssp.compose(fullfile(d, 'Chain.ssp'), components, connections);
s = NFlow.ssp.info(f);
disp({s.components.name});
``````


== Voir aussi

#nlink(<nflow_ssp:NFlow.ssp.export>)[NFlow.ssp.export];, #nlink(<nflow_engine:NFlow.exportfmu>)[NFlow.exportfmu];, #nlink(<nflow_ssp:NFlow.ssp.import>)[NFlow.ssp.import];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
)

// Auteur: Allan CORNET

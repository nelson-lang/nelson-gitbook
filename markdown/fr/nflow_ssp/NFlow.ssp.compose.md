# NFlow.ssp.compose

Compose des modèles NFlow en un paquet SSP.

## 📝 Syntaxe

- sspPath = NFlow.ssp.compose(sspFile, components)
- sspPath = NFlow.ssp.compose(sspFile, components, connections)

## 📥 Argument d'entrée

- sspFile - vecteur de caractères : chemin du paquet SSP (<b>.ssp</b>) à écrire. Son nom est le nom du système.
- components - tableau de structures avec les champs <b>name</b> (nom du composant) et <b>model</b> (chemin du modèle <b>.nflow</b> du composant).
- connections - tableau de structures avec les champs <b>startElement</b>, <b>startConnector</b>, <b>endElement</b> et <b>endConnector</b>. Les connecteurs sont les noms des ports des modèles (les noms de leurs blocs Inport et Outport) ; un <b>startElement</b> vide désigne une entrée de la composition, un <b>endElement</b> vide une sortie. Par défaut : aucune connexion.

## 📤 Argument de sortie

- sspPath - vecteur de caractères : chemin du paquet écrit.

## 📄 Description


<b>NFlow.ssp.compose</b> exporte chaque modèle de composant en FMU FMI 3.0 avec <b>NFlow.exportfmu</b>, relie les blocs FMU comme l'indiquent les connexions (les connecteurs de la composition deviennent des blocs Inport et Outport) et écrit le diagramme obtenu en paquet SSP 2.0 avec <b>NFlow.ssp.export</b>. Le paquet contient les FMU : il s'exécute sans les modèles. 

Un composant ou un connecteur inconnu dans une connexion est une erreur.

## 📚 Bibliographie

System Structure and Parameterization standard, Modelica Association Project SSP, versions 1.0 et 2.0.

## 💡 Exemple

Deux copies d'un modèle de gain en série

```matlab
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
```


## 🔗 Voir aussi

[NFlow.ssp.export](../nflow_ssp/NFlow.ssp.export.md), [NFlow.exportfmu](../nflow_engine/NFlow.exportfmu.md), [NFlow.ssp.import](../nflow_ssp/NFlow.ssp.import.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

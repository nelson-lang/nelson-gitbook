# NFlow.registerImporter

Enregistre un importeur de modèles pour une extension de fichier.

## 📝 Syntaxe

- NFlow.registerImporter(ext, handler)
- NFlow.registerImporter(ext, handler, 'Description', d, 'Module', m)
- ext = NFlow.registerImporter(...)

## 📥 Argument d'entrée

- ext - une extension de fichier, avec ou sans son point ('.xyz' ou 'xyz') ; la casse est ignorée. '.nflow' ne peut pas être enregistrée.
- handler - un handle vers une fonction nommée, ou son nom (une fonction d'espace de noms comme 'NFlow.ssp.internal.importer' est acceptée). Les fonctions anonymes sont refusées : le registre conserve un nom de fonction.
- 'Description' - un texte montré à l'utilisateur, par exemple dans le menu Importer de l'éditeur.
- 'Module' - le nom du module qui fournit l'importeur.

## 📤 Argument de sortie

- ext - l'extension telle qu'enregistrée : en minuscules, avec son point.

## 📄 Description


<b>NFlow.registerImporter</b> déclare une fonction qui convertit les fichiers d'un autre format en modèle NFlow. Le handler est appelé sous la forme 

<b>[nflowFile, report] = handler(srcFile, options)</b> 

où <b>srcFile</b> est le fichier à importer et <b>options.Destination</b> le dossier où écrire le modèle <b>.nflow</b>. Le handler renvoie le chemin du modèle écrit et, s'il le souhaite, un rapport. Un handler à une seule sortie est accepté. 

Une fois l'extension enregistrée, ses fichiers s'ouvrent comme des modèles : 

- <b>open\_system</b> et <b>load\_system</b> importent le fichier, puis ouvrent ou chargent le modèle ; 
- <b>uiopen</b> et les associations de fichiers (double-clic sur un fichier, fichier passé à Nelson sur sa ligne de commande) envoient le fichier à <b>open\_system</b> ; 
- le menu <b>Fichier > Importer...</b> de l'éditeur propose les extensions enregistrées. 

Le modèle est écrit dans un dossier de <b>tempdir()</b> qui porte le nom du fichier (<b><nom>\_<extension></b>). 

Un module enregistre ses importeurs dans son <b>etc/startup.m</b> et les retire dans son <b>etc/finish.m</b> avec <b>NFlow.unregisterImporter</b>. Enregistrer de nouveau une extension remplace son importeur. Le module <b>nflow\_ssp</b> enregistre les importeurs des archives <b>.ssp</b> et des descriptions <b>.ssd</b>.

## 💡 Exemples

Un importeur de fichiers '.xyz', enregistré sous xyz_import.m dans le chemin, déclaré au démarrage de son module.

```matlab
% xyz_import.m
% function [nflowFile, report] = xyz_import(srcFile, options)
%   [~, stem] = fileparts(srcFile);
%   nflowFile = fullfile(options.Destination, [stem, '.nflow']);
%   ... écrire le modèle dans nflowFile ...
%   report = struct('source', srcFile);
% end

% etc/startup.m du module
NFlow.registerImporter('.xyz', @xyz_import, 'Description', 'Modèle XYZ', 'Module', 'my_module');

% etc/finish.m du module
NFlow.unregisterImporter('.xyz');
```
Les importeurs enregistrés.

```matlab
list = NFlow.importers();
{list.extension}
```


## 🔗 Voir aussi

[NFlow.importers](../nflow_engine/NFlow.importers.md), [NFlow.unregisterImporter](../nflow_engine/NFlow.unregisterImporter.md), [load_system](../nflow_engine/load_system.md), [open_system](../nflow_gui/open_system.md), [NFlow.ssp.import](../nflow_ssp/NFlow.ssp.import.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

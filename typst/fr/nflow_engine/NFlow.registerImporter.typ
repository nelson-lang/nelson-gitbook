#import "nelson_help.typ": *

= NFlow.registerImporter <nflow_engine:NFlow.registerImporter>

Enregistre un importeur de modèles pour une extension de fichier.

== Syntaxe

- #raw("NFlow.registerImporter(ext, handler)");
- #raw("NFlow.registerImporter(ext, handler, 'Description', d, 'Module', m)");
- #raw("ext = NFlow.registerImporter(...)");

== Argument d'entrée

/ ext: une extension de fichier, avec ou sans son point ('.xyz' ou 'xyz') ; la casse est ignorée. '.nflow' ne peut pas être enregistrée.
/ handler: un handle vers une fonction nommée, ou son nom (une fonction d'espace de noms comme 'NFlow.ssp.internal.importer' est acceptée). Les fonctions anonymes sont refusées : le registre conserve un nom de fonction.
/ 'Description': un texte montré à l'utilisateur, par exemple dans le menu Importer de l'éditeur.
/ 'Module': le nom du module qui fournit l'importeur.

== Argument de sortie

/ ext: l'extension telle qu'enregistrée : en minuscules, avec son point.

== Description

#strong[NFlow.registerImporter]; déclare une fonction qui convertit les fichiers d'un autre format en modèle NFlow. Le handler est appelé sous la forme

 #strong[\[nflowFile, report\] \= handler(srcFile, options)];

 où #strong[srcFile]; est le fichier à importer et #strong[options.Destination]; le dossier où écrire le modèle #strong[.nflow];. Le handler renvoie le chemin du modèle écrit et, s'il le souhaite, un rapport. Un handler à une seule sortie est accepté.

 Une fois l'extension enregistrée, ses fichiers s'ouvrent comme des modèles :

 

- #strong[open\_system]; et #strong[load\_system]; importent le fichier, puis ouvrent ou chargent le modèle ;
- #strong[uiopen]; et les associations de fichiers (double-clic sur un fichier, fichier passé à Nelson sur sa ligne de commande) envoient le fichier à #strong[open\_system]; ;
- le menu #strong[Fichier \> Importer...]; de l'éditeur propose les extensions enregistrées. Le modèle est écrit dans un dossier de #strong[tempdir()]; qui porte le nom du fichier (#strong[\<nom\>\_\<extension\>];).

 Un module enregistre ses importeurs dans son #strong[etc\/startup.m]; et les retire dans son #strong[etc\/finish.m]; avec #strong[NFlow.unregisterImporter];. Enregistrer de nouveau une extension remplace son importeur. Le module #strong[nflow\_ssp]; enregistre les importeurs des archives #strong[.ssp]; et des descriptions #strong[.ssd];.


== Exemples

Un importeur de fichiers '.xyz', enregistré sous xyz\_import.m dans le chemin, déclaré au démarrage de son module.

``````matlab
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
``````

Les importeurs enregistrés.

``````matlab
list = NFlow.importers();
{list.extension}
``````


== Voir aussi

#nlink(<nflow_engine:NFlow.importers>)[NFlow.importers];, #nlink(<nflow_engine:NFlow.unregisterImporter>)[NFlow.unregisterImporter];, #nlink(<nflow_engine:load_system>)[load\_system];, #nlink(<nflow_gui:open_system>)[open\_system];, #nlink(<nflow_ssp:NFlow.ssp.import>)[NFlow.ssp.import];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

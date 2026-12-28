#import "nelson_help.typ": *

= NFlow.importers <nflow_engine:NFlow.importers>

Les importeurs de modèles enregistrés.

== Syntaxe

- #raw("list = NFlow.importers()");

== Argument de sortie

/ list: un tableau de structures, trié par extension, avec les champs #strong[extension]; (en minuscules, avec son point), #strong[handler]; (le nom de la fonction), #strong[description]; et #strong[module];.

== Description

#strong[NFlow.importers]; liste les importeurs déclarés avec #strong[NFlow.registerImporter]; : les formats que #strong[open\_system];, #strong[load\_system];, #strong[uiopen];, les associations de fichiers et le menu Importer de l'éditeur savent ouvrir.


== Exemple

Les extensions et leurs modules.

``````matlab
list = NFlow.importers();
[{list.extension}; {list.module}]
``````


== Voir aussi

#nlink(<nflow_engine:NFlow.registerImporter>)[NFlow.registerImporter];, #nlink(<nflow_engine:NFlow.unregisterImporter>)[NFlow.unregisterImporter];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

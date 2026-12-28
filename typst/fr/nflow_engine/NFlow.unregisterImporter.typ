#import "nelson_help.typ": *

= NFlow.unregisterImporter <nflow_engine:NFlow.unregisterImporter>

Retire l'importeur de modèles d'une extension de fichier.

== Syntaxe

- #raw("NFlow.unregisterImporter(ext)");
- #raw("tf = NFlow.unregisterImporter(ext)");

== Argument d'entrée

/ ext: une extension de fichier, avec ou sans son point ; la casse est ignorée.

== Argument de sortie

/ tf: vrai quand un importeur a été retiré, faux quand aucun n'était enregistré pour l'extension.

== Description

#strong[NFlow.unregisterImporter]; retire l'importeur déclaré avec #strong[NFlow.registerImporter];. Un module l'appelle dans son #strong[etc\/finish.m];. Ensuite, les fichiers de cette extension ne sont plus importés par #strong[open\_system];, #strong[load\_system]; ni #strong[uiopen];.


== Exemple

etc\/finish.m d'un module qui a enregistré les fichiers '.xyz'.

``````matlab
NFlow.unregisterImporter('.xyz');
``````


== Voir aussi

#nlink(<nflow_engine:NFlow.registerImporter>)[NFlow.registerImporter];, #nlink(<nflow_engine:NFlow.importers>)[NFlow.importers];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

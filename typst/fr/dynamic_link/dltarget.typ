#import "nelson_help.typ": *

= dltarget <dynamic_link:dltarget>

Retourne l'architecture ciblée par les outils de liaison dynamique.

== Syntaxe

- #raw("arch = dltarget()");

== Argument de sortie

/ arch: une chaîne : l'architecture en cours d'exécution (voir computer('arch')), ou 'wasm32' pour une compilation croisée.

== Description

#strong[dltarget()]; retourne l'architecture pour laquelle #strong[dlgeneratemake];, #strong[dlmake]; et #strong[getdynlibext]; construisent.

 Par défaut, il s'agit de l'architecture en cours d'exécution. Lorsque la variable d'environnement #strong[NELSON\_DL\_TARGET]; vaut #strong[wasm32];, les outils de liaison dynamique décrivent un module secondaire Emscripten pour le moteur WebAssembly au lieu d'une bibliothèque native : #strong[dlgeneratemake]; génère un projet CMake qui inclut les paramètres de compilation et d'édition de liens partagés du moteur (#strong[NELSON\_WASM\_BUILD\_DIR\/generated\/wasm-runtime\/side-module.cmake];, par défaut #strong[temp\/build-wasm];), #strong[dlmake]; le configure avec la chaîne d'outils Emscripten trouvée via #strong[EMSDK];, et #strong[getdynlibext]; retourne #strong[.so]; quel que soit le système hôte. Un script de construction de toolbox basé sur ces fonctions n'a donc besoin d'aucune modification pour être empaqueté pour le navigateur avec #strong[nmm('pack', ..., '-target', 'wasm32')];.


== Exemple

``````matlab
dltarget()
setenv('NELSON_DL_TARGET', 'wasm32');
dltarget()
getdynlibext()
setenv('NELSON_DL_TARGET', '');
``````


== Voir aussi

#nlink(<dynamic_link:dlgeneratemake>)[dlgeneratemake];, #nlink(<dynamic_link:dlmake>)[dlmake];, #nlink(<dynamic_link:getdynlibext>)[getdynlibext];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

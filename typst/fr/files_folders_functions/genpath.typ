#import "nelson_help.typ": *

= genpath <files_folders_functions:genpath>

Génère une chaîne de chemin récursive.

== Syntaxe

- #raw("p = genpath(folder)");

== Description

#strong[genpath]; retourne une chaîne contenant #strong[folder]; et ses sous-dossiers inclus, séparés par #strong[pathsep];.


== Exemple

``````matlab
p = genpath(tempdir())
``````


== Voir aussi

#nlink(<files_folders_functions:pathsep>)[pathsep];, #nlink(<files_folders_functions:fullfile>)[fullfile];.

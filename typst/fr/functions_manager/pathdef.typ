#import "nelson_help.typ": *

= pathdef <functions_manager:pathdef>

Chemin de recherche enregistré par savepath.

== Syntaxe

- #raw("p = pathdef()");
- #raw("p = pathdef(first, last)");

== Argument d'entrée

/ first: un tableau de cellules de chaînes : répertoires à placer avant les répertoires des modules.
/ last: un tableau de cellules de chaînes : répertoires à placer après les répertoires des modules.

== Argument de sortie

/ p: un vecteur de caractères : répertoires séparés par #strong[pathsep];.

== Description

#strong[pathdef]; renvoie le chemin de recherche composé du répertoire #strong[userpath];, des répertoires enregistrés par #strong[savepath]; et des répertoires des modules de la session courante.

 Si aucun chemin de recherche n'a été enregistré, le résultat contient seulement le répertoire #strong[userpath]; et les répertoires des modules.

 #strong[pathdef]; ne modifie pas le chemin de recherche. Utilisez #strong[path(pathdef())]; pour revenir au chemin de recherche enregistré.

 #strong[pathdef(first, last)]; utilise les deux listes données à la place des répertoires enregistrés. Les fichiers écrits par #strong[savepath(filename)]; utilisent cette syntaxe.


== Exemple

Nombre de répertoires du chemin de recherche enregistré

``````matlab
p = pathdef();
folders = strsplit(p, pathsep());
numel(folders)

``````


== Voir aussi

#nlink(<functions_manager:savepath>)[savepath];, #nlink(<functions_manager:path>)[path];, #nlink(<functions_manager:addpath>)[addpath];, #nlink(<functions_manager:restoredefaultpath>)[restoredefaultpath];, #nlink(<functions_manager:userpath>)[userpath];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

#import "nelson_help.typ": *

= rehash <functions_manager:rehash>

Réinitialise le cache des répertoires du chemin de recherche de Nelson.

== Syntaxe

- #raw("rehash");
- #raw("rehash path");
- #raw("rehash(option)");

== Argument d'entrée

/ option: un vecteur de caractères ou une chaîne scalaire : 'path', 'toolbox', 'pathreset', 'toolboxreset' ou 'toolboxcache'. Chaque option réanalyse le chemin et recharge les fichiers modifiés.

== Description

#strong[rehash()]; réinitialise le cache des répertoires du chemin de recherche de Nelson.

 Les fichiers de fonction, de script, privés et de classe modifiés sur le disque (date d'écriture ou taille) depuis leur chargement sont rechargés à leur prochain appel.

 Cela se produit à chaque commande exécutée depuis l'invite, pour les fichiers des dossiers ajoutés par #strong[addpath];, du dossier courant et du chemin utilisateur.

 Vous devriez utiliser #strong[rehash()]; uniquement lorsque vous exécutez un fichier .m qui met à jour un autre fichier .m et l'appelle avant de revenir à l'invite.


== Exemple

``````matlab
rehash()
``````


== Voir aussi

#nlink(<functions_manager:addpath>)[addpath];, #nlink(<functions_manager:path>)[path];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], [les fichiers modifiés sont rechargés depuis l'invite et par rehash ; argument option ajouté.],
)

// Auteur: Allan CORNET

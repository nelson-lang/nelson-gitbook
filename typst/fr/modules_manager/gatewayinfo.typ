#import "nelson_help.typ": *

= gatewayinfo <modules_manager:gatewayinfo>

Retourne des informations sur une gateway.

== Syntaxe

- #raw("[gateway_name, builtin_list] = gatewayinfo(dyn_lib_path)");
- #raw("[gateway_name, builtin_list, state] = gatewayinfo(dyn_lib_path)");

== Argument d'entrée

/ dyn\_lib\_path: chaîne : chemin d'une bibliothèque dynamique préparée pour Nelson.

== Argument de sortie

/ gateway\_name: chaîne : nom de la gateway
/ builtin\_list: cellule de chaînes : liste des builtin présents dans cette gateway
/ state: chaîne : état courant de la gateway, #strong[loaded];, #strong[lazy]; ou #strong[not\_loaded];

== Description

#strong[\[gateway\_name, builtin\_list\] \= gatewayinfo(dyn\_lib\_path)]; récupère des informations sur une gateway.

 La bibliothèque dynamique doit fournir un point d'entrée C nomme #strong[GetGatewayDescriptor];.

 La troisième sortie optionnelle indique si la gateway est chargée, enregistrée en lazy-loading ou non enregistrée.

 Les métadonnées de descriptor peuvent être réutilisées depuis le cache unique #strong[prefdir()\/gateway\_cache.json];; l'entrée du cache est reconstruite automatiquement quand la bibliothèque dynamique est modifiée.

 Si le fichier n'existe pas, une erreur est levée.


== Exemple

``````matlab
[gateway_name, builtin_list, state] = gatewayinfo(modulepath('time', 'builtin'))

``````


== Voir aussi

#nlink(<modules_manager:addgateway>)[addgateway];, #nlink(<modules_manager:removegateway>)[removegateway];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
)

// Auteur: Allan CORNET

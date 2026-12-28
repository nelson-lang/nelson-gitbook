#import "nelson_help.typ": *

= addgateway <modules_manager:addgateway>

Ajoute dynamiquement des builtins au moment de l'exécution.

== Syntaxe

- #raw("addgateway(dyn_lib_path)");
- #raw("addgateway(dyn_lib_path, mode)");
- #raw("addgateway(dyn_lib_path, module_name, mode)");

== Argument d'entrée

/ dyn\_lib\_path: chaîne : chemin d'une bibliothèque dynamique préparée pour Nelson.
/ mode: chaîne : #strong[auto]; utilise le cache gateway et le lazy-loading quand c'est possible, #strong[loaded]; force le chargement immédiat.

== Description

#strong[addgateway(dyn\_lib\_path)]; ajoute dynamiquement des builtins au moment de l'exécution.

 La bibliothèque dynamique doit fournir #strong[GetGatewayDescriptor]; et #strong[AddGateway];.

 Par défaut, le mode #strong[auto]; enregistre les builtins lazy depuis le cache quand c'est possible. Utiliser #strong[loaded]; force le chargement immédiat de la bibliothèque dynamique.

 Les descriptors de gateway sont stockés dans un cache unique, #strong[prefdir()\/gateway\_cache.json];. Nelson reconstruit automatiquement l'entrée du cache quand la bibliothèque dynamique est modifiée.

 Définir #strong[NELSON\_GATEWAY\_TRACE\=1]; affiche les décisions de cache et de chargement des gateways. Définir #strong[NELSON\_GATEWAY\_FORCE\_LOADED\=1]; force le chargement immédiat de toutes les gateways.

 Si la gateway est déjà chargée, aucune erreur ni avertissement ne sera levé.


== Exemple

Ajouter la gateway pour le module time :

``````matlab
addgateway(modulepath('time', 'builtin'), 'loaded')
``````


== Voir aussi

#nlink(<modules_manager:removegateway>)[removegateway];, #nlink(<modules_manager:gatewayinfo>)[gatewayinfo];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
)

// Auteur: Allan CORNET
